From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unibilium: 2.1.2 -> 2.1.4
Date: Sun, 30 Aug 2026 08:46:23 +0000
Message-ID: <557934.patch.88bdbb9d57ea@nixpkgs.nixlore.dev>
In-Reply-To: <557934@nixpkgs.nixlore.dev>
References: <557934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557934/commits/88bdbb9d57eae626e34a8cdf8ff0e071379da063
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unibilium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unibilium/package.nix b/pkgs/by-name/un/unibilium/package.nix
index 39d9bf2f52fc..e663f6fe8d22 100644
--- a/pkgs/by-name/un/unibilium/package.nix
+++ b/pkgs/by-name/un/unibilium/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unibilium";
-  version = "2.1.2";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
     owner = "neovim";
     repo = "unibilium";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-6bFZtR8TUZJembRBj6wUUCyurUdsn3vDGnCzCti/ESc=";
+    sha256 = "sha256-x7rAjKZRKt0CvfIAAoxBeUMlHKpSgi+k3KIfvwW3oiQ=";
   };
 
   strictDeps = true;
