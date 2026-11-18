From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unfold: 1.0.3 -> 1.0.4
Date: Wed, 18 Nov 2026 01:02:08 +0000
Message-ID: <589709.patch.cf8cc94137f6@nixpkgs.nixlore.dev>
In-Reply-To: <589709@nixpkgs.nixlore.dev>
References: <589709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589709/commits/cf8cc94137f63e9f9ca52f95a150475de87612f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unfold/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unfold/package.nix b/pkgs/by-name/un/unfold/package.nix
index bf397cdffe02..1b7b20ad08a0 100644
--- a/pkgs/by-name/un/unfold/package.nix
+++ b/pkgs/by-name/un/unfold/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unfold";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "unfold";
     tag = finalAttrs.version;
-    hash = "sha256-PPJ7jbmTgHtX817YvqhumWcPeuY8eIQRvJ3Yi8Gez8s=";
+    hash = "sha256-IxlLMShhIICQvMEmCaFOl/v6zHJLTjtsSsiNyyyMe0o=";
   };
 
   strictDeps = true;
