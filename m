From: "Justin Hill" <justin.hill@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigi: 3.7.1 -> 3.8.0
Date: Tue, 30 Jun 2026 17:36:18 +0000
Message-ID: <537134.patch.8ef2fc4013ec@nixpkgs.nixlore.dev>
In-Reply-To: <537134@nixpkgs.nixlore.dev>
References: <537134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537134/commits/8ef2fc4013ecb2ebbce20f1e76d2ba0b65e55960
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/sigi/package.nix b/pkgs/by-name/si/sigi/package.nix
index 7e16c9f82c67..00c4d27ce137 100644
--- a/pkgs/by-name/si/sigi/package.nix
+++ b/pkgs/by-name/si/sigi/package.nix
@@ -9,14 +9,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sigi";
-  version = "3.7.1";
+  version = "3.8.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Tsrfan7aejP2oy9x9VoTIq0ba0s0tnx1RTlAB0v6eis=";
+    hash = "sha256-O/M0NBES215xLwktgOTVIKeXpDXQHDJcJKV3ej5ILEw=";
   };
 
-  cargoHash = "sha256-SFT0quq5e37tFa07sCFjb8u8scZLjhICBvKdQOR8s14=";
+  cargoHash = "sha256-0jB/eMXEMNEapqwSeFD6aHsYhzHTEYxL3usFrCCZ4uI=";
   nativeBuildInputs = [ installShellFiles ];
 
   # In case anything goes wrong.
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Organizing CLI for people who don't love organizing";
-    homepage = "https://github.com/sigi-cli/sigi";
+    homepage = "https://github.com/so-dang-cool/sigi";
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ booniepepper ];
     mainProgram = "sigi";
