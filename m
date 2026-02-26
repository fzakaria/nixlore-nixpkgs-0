From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeorion: 0.5.1.1 -> 0.5.1.2
Date: Thu, 26 Feb 2026 15:05:05 +0000
Message-ID: <494396.patch.358d741e3f71@nixpkgs.nixlore.dev>
In-Reply-To: <494396@nixpkgs.nixlore.dev>
References: <494396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494396/commits/358d741e3f71c1811a47baea80eb9dffe00ad95d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeorion/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeorion/package.nix b/pkgs/by-name/fr/freeorion/package.nix
index c7f068f1023e..8e022a6aaf60 100644
--- a/pkgs/by-name/fr/freeorion/package.nix
+++ b/pkgs/by-name/fr/freeorion/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeorion";
-  version = "0.5.1.1";
+  version = "0.5.1.2";
 
   src = fetchFromGitHub {
     owner = "freeorion";
     repo = "freeorion";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0z3EPiSlViWQzpUu6+4IZ3ih0pbwdkZWAiVPsVcJr8o=";
+    hash = "sha256-/pLNOkxjuh/vdQQZQ9BzPCMygYPMDJDJuSXxn5lJt2o=";
   };
 
   buildInputs = [
