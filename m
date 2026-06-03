From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yek: 0.25.2 -> 0.25.3
Date: Wed, 03 Jun 2026 16:06:30 +0000
Message-ID: <527643.patch.48bcfb80b323@nixpkgs.nixlore.dev>
In-Reply-To: <527643@nixpkgs.nixlore.dev>
References: <527643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527643/commits/48bcfb80b3234d627ba3347d45be4fc6bb31d4dc
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ye/yek/package.nix b/pkgs/by-name/ye/yek/package.nix
index 86f1532e1779..8342d2e82b7e 100644
--- a/pkgs/by-name/ye/yek/package.nix
+++ b/pkgs/by-name/ye/yek/package.nix
@@ -8,7 +8,7 @@
   versionCheckHook,
 }:
 let
-  version = "0.25.2";
+  version = "0.25.3";
 in
 rustPlatform.buildRustPackage {
   pname = "yek";
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage {
     owner = "bodo-run";
     repo = "yek";
     tag = "v${version}";
-    hash = "sha256-2gt/leOEhdvj5IXp0Kl3ooUk8eclsMkt6JCIvPsKhMI=";
+    hash = "sha256-pRDcH+KqD1xl7PEH8FCEV9w51TLvWFYph5hu51SLaog=";
   };
 
-  cargoHash = "sha256-gjDcw8mMZgoy7kjXlBYHhOgYXOV+XoMgflkZoggz42Q=";
+  cargoHash = "sha256-Fb5/suTtR47KwUipKZoDU7cUo9xwwlJ/alNFm9fvFUQ=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
