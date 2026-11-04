From: "Nojus" <contact@nojus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iloader: 2.4.0 -> 2.4.1
Date: Wed, 04 Nov 2026 18:35:04 +0000
Message-ID: <583277.patch.a033e62b0786@nixpkgs.nixlore.dev>
In-Reply-To: <583277@nixpkgs.nixlore.dev>
References: <583277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583277/commits/a033e62b078687c8c8e55f7e03799d97f5b1d723
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/iloader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/il/iloader/package.nix b/pkgs/by-name/il/iloader/package.nix
index d5d254949ba7..f435339eb579 100644
--- a/pkgs/by-name/il/iloader/package.nix
+++ b/pkgs/by-name/il/iloader/package.nix
@@ -23,13 +23,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "iloader";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "nab138";
     repo = "iloader";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-fiMLl0OkG9/+T/gEIAeK23TrPOQzm5e0yk6oX9VFsr8=";
+    sha256 = "sha256-AJMzQJcLEdfQic6chV2CwNzCzSfnGJ1NWzEef+Y8nn8=";
   };
 
   nodeModules = stdenv.mkDerivation {
@@ -72,7 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = "src-tauri";
-  cargoHash = "sha256-hn+TQtDLs8/JA/XH4w8rPjC7vujJ1OzX5k80koeZ2s8=";
+  cargoHash = "sha256-Pv9V4aAU+QoCjJZSNpokDn+xt1uzQE6JtxH41y7vNQc=";
 
   doCheck = false;
 
