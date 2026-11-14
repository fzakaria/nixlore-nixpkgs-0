From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-feature-combinations: 0.8.0 -> 0.9.0
Date: Sat, 14 Nov 2026 22:09:09 +0000
Message-ID: <588374.patch.105cec2488e3@nixpkgs.nixlore.dev>
In-Reply-To: <588374@nixpkgs.nixlore.dev>
References: <588374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588374/commits/105cec2488e3634a2cf04c52515744e314231808
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-feature-combinations/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-feature-combinations/package.nix b/pkgs/by-name/ca/cargo-feature-combinations/package.nix
index 3f41d664dc70..880b38145122 100644
--- a/pkgs/by-name/ca/cargo-feature-combinations/package.nix
+++ b/pkgs/by-name/ca/cargo-feature-combinations/package.nix
@@ -9,16 +9,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cargo-feature-combinations";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "romnn";
     repo = "cargo-feature-combinations";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wAkwdOJACk+Hebsl1gYbnkLfdGkvFmIZ6hgrwjDRMZ0=";
+    hash = "sha256-LVyt8Mozt/ew0Fbp1LGGHMTHWE+rZacdYfvM2QjGtyc=";
   };
 
-  cargoHash = "sha256-q+Nv4+1J2f2ClAxrpn6DKGDUfWf0fR4G4ibZktwoc9Q=";
+  cargoHash = "sha256-IkUjbjbi3vjhaszwpx2hK7YJP34VzQO6qUGtshSKrDk=";
 
   passthru.updateScript = nix-update-script { };
 
