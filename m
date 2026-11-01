From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcli: 2.13.0 -> 2.14.0
Date: Sun, 01 Nov 2026 15:53:50 +0000
Message-ID: <581812.patch.dc3f14c30754@nixpkgs.nixlore.dev>
In-Reply-To: <581812@nixpkgs.nixlore.dev>
References: <581812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581812/commits/dc3f14c30754c5cabf120d9d46cee6207803e15c
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcli/package.nix b/pkgs/by-name/gc/gcli/package.nix
index e8b20d046b56..452455aa0a9f 100644
--- a/pkgs/by-name/gc/gcli/package.nix
+++ b/pkgs/by-name/gc/gcli/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gcli";
-  version = "2.13.0";
+  version = "2.14.0";
 
   src = fetchFromSourcehut {
     owner = "~herrhotzenplotz";
     repo = "gcli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Ow899ehIln+2E5j/MNA7XCRSBNCeaJ16ePR/u0qXvos=";
+    hash = "sha256-cmhoVABA0WLUQALi1ILy+heY4hKF+6uTVdZIFz3EZas=";
   };
 
   nativeBuildInputs = [
