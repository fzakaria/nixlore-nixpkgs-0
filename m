From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trgui-ng: 1.5.0 -> 1.5.1
Date: Thu, 11 Dec 2025 04:39:20 +0000
Message-ID: <469810.patch.089dff171f9c@nixpkgs.nixlore.dev>
In-Reply-To: <469810@nixpkgs.nixlore.dev>
References: <469810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469810/commits/089dff171f9cd448b316f22906a7e81554314cce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trgui-ng/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/trgui-ng/package.nix b/pkgs/by-name/tr/trgui-ng/package.nix
index 7c016eeceddf..e8e131cfa48e 100644
--- a/pkgs/by-name/tr/trgui-ng/package.nix
+++ b/pkgs/by-name/tr/trgui-ng/package.nix
@@ -15,13 +15,13 @@
   webkitgtk_4_1,
 }:
 let
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "openscopeproject";
     repo = "TrguiNG";
     tag = "v${version}";
-    hash = "sha256-N049HA+X9DcXyhmFbnxjfbQoKlf3dA73c1IOYFrDgwc=";
+    hash = "sha256-IcOkKYxkU7c+sIPcig10sR1L66xb7oYim7KALWsz9rQ=";
   };
 
   meta = {
@@ -34,7 +34,7 @@ let
   frontend = buildNpmPackage (finalAttrs: {
     pname = "TrguiNG-frontend";
     inherit version src;
-    npmDepsHash = "sha256-Ql1/itjEfvYigUzEZDWsGgJj7oZ1p6Bo00eLHRVHi4c=";
+    npmDepsHash = "sha256-5ev3Aj1fIy/qvw543OwdGTTWmdqbpobJdTGlX5B2VD0=";
 
     npmBuildScript = "webpack-prod";
 
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "TrguiNG";
   inherit version src;
 
-  cargoHash = "sha256-YGBLAO8lFvbowbT3yt2m/OQrpGzWghtyyZQJeYVQijA=";
+  cargoHash = "sha256-coyKwBz26Ohl/+gJS8X+kTYOhaQ1pfY7/rbupF+CaUY=";
 
   postPatch = ''
     cp ${dbip-country-lite}/share/dbip/dbip-country-lite.mmdb src-tauri/dbip.mmdb
