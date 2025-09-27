From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencollada-blender: fix homepage url
Date: Sat, 27 Sep 2025 10:03:39 +0000
Message-ID: <446603.patch.f5102af824e7@nixpkgs.nixlore.dev>
In-Reply-To: <446603@nixpkgs.nixlore.dev>
References: <446603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446603/commits/f5102af824e7037cfd28c1803f006fb826b24fe0
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencollada-blender/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencollada-blender/package.nix b/pkgs/by-name/op/opencollada-blender/package.nix
index 1fa9ebb2703b..f2dadea7c70c 100644
--- a/pkgs/by-name/op/opencollada-blender/package.nix
+++ b/pkgs/by-name/op/opencollada-blender/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Library for handling the COLLADA file format";
-    homepage = "https://github.com/KhronosGroup/OpenCOLLADA/";
+    homepage = "https://github.com/aras-p/OpenCOLLADA";
     maintainers = [ lib.maintainers.amarshall ];
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
