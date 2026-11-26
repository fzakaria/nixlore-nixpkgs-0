From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-feature-combinations: 0.9.0 -> 0.10.0
Date: Thu, 26 Nov 2026 14:10:57 +0000
Message-ID: <593649.patch.23e8e825e664@nixpkgs.nixlore.dev>
In-Reply-To: <593649@nixpkgs.nixlore.dev>
References: <593649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593649/commits/23e8e825e664a5d0a31387f4cffa726c38549d3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-feature-combinations/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-feature-combinations/package.nix b/pkgs/by-name/ca/cargo-feature-combinations/package.nix
index 880b38145122..36792adb0add 100644
--- a/pkgs/by-name/ca/cargo-feature-combinations/package.nix
+++ b/pkgs/by-name/ca/cargo-feature-combinations/package.nix
@@ -9,16 +9,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cargo-feature-combinations";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "romnn";
     repo = "cargo-feature-combinations";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LVyt8Mozt/ew0Fbp1LGGHMTHWE+rZacdYfvM2QjGtyc=";
+    hash = "sha256-AUZS8HxgR97JQenjTqTUy+u7Qb1Kt+XKCpp+B51tkE8=";
   };
 
-  cargoHash = "sha256-IkUjbjbi3vjhaszwpx2hK7YJP34VzQO6qUGtshSKrDk=";
+  cargoHash = "sha256-iHpQH4B6UKr++1lP1KPq/UNTUFY22W+WMUrjfwU1vbo=";
 
   passthru.updateScript = nix-update-script { };
 
