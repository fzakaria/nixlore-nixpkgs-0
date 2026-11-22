From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yek: 0.25.5 -> 0.26.0
Date: Sun, 22 Nov 2026 21:04:56 +0000
Message-ID: <591850.patch.54a191d00188@nixpkgs.nixlore.dev>
In-Reply-To: <591850@nixpkgs.nixlore.dev>
References: <591850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591850/commits/54a191d00188d38431034fe3f667c13570497d97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ye/yek/package.nix b/pkgs/by-name/ye/yek/package.nix
index dc6c542f8525..74ade57d372d 100644
--- a/pkgs/by-name/ye/yek/package.nix
+++ b/pkgs/by-name/ye/yek/package.nix
@@ -8,7 +8,7 @@
   versionCheckHook,
 }:
 let
-  version = "0.25.5";
+  version = "0.26.0";
 in
 rustPlatform.buildRustPackage {
   pname = "yek";
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage {
     owner = "mohsen1";
     repo = "yek";
     tag = "v${version}";
-    hash = "sha256-CuTIBAZjlAnacrCEUf8zwclyNQHNUPhjc+9Uk2QQ5HY=";
+    hash = "sha256-lNPao/jqdRcxj9tVGwmJC5GDxV+HOsq/hACLxQy/YTU=";
   };
 
-  cargoHash = "sha256-FHniPaUfdbjSRsBccOfe1ea6WbhfQyBIxWqpNiCEkcA=";
+  cargoHash = "sha256-O36Hyl8vggeXKjNp/pM6prpNIboL/Kjepk/+xwsFShU=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
