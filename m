From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oha: 1.16.0 -> 1.17.0
Date: Sat, 14 Nov 2026 13:27:50 +0000
Message-ID: <588174.patch.60a955566580@nixpkgs.nixlore.dev>
In-Reply-To: <588174@nixpkgs.nixlore.dev>
References: <588174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588174/commits/60a955566580841e0ab153f26f61990fca4b2df7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oha/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oha/package.nix b/pkgs/by-name/oh/oha/package.nix
index 64a14d2cf26d..b22dccceb74b 100644
--- a/pkgs/by-name/oh/oha/package.nix
+++ b/pkgs/by-name/oh/oha/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oha";
-  version = "1.16.0";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "hatoo";
     repo = "oha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ajJFrcHvXKtbmLbu8xlinr68PgI+IlP5CTlkVD2uvVM=";
+    hash = "sha256-ujFZa/eo1rjmpgjsTxhKuXLWg4P0FYcRyOn1RJ03Ycw=";
   };
 
-  cargoHash = "sha256-ONsYMaX4ZFmRd8+Pr33jg1iGkm4k5RktYl/6FHhfLhw=";
+  cargoHash = "sha256-OTvWXJhk6bmiU5sIkAz5fz0nNgbsxafcPi30cunyEfU=";
 
   env = {
     CARGO_PROFILE_RELEASE_LTO = "fat";
