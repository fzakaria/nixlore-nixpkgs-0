From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tzf-rs: 2.1.3 -> 2.3.0
Date: Wed, 04 Nov 2026 23:33:01 +0000
Message-ID: <583380.patch.0c83bcf08cad@nixpkgs.nixlore.dev>
In-Reply-To: <583380@nixpkgs.nixlore.dev>
References: <583380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583380/commits/0c83bcf08cad46fe71499de012b230566d4dbb1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tz/tzf-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tz/tzf-rs/package.nix b/pkgs/by-name/tz/tzf-rs/package.nix
index c0d176b2f338..01c3f6ce98d1 100644
--- a/pkgs/by-name/tz/tzf-rs/package.nix
+++ b/pkgs/by-name/tz/tzf-rs/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tzf-rs";
-  version = "2.1.3";
+  version = "2.3.0";
 
   __structuredAttrs = true;
 
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ringsaturn";
     repo = "tzf-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tApPh/VewE65LAQlcrEPeG7CKC7v+QLjigTYLsn1zRw=";
+    hash = "sha256-KVhsPN7zU5VbaLksA5nQpZxft7ZzCClkL9nRjgyblPg=";
   };
 
   buildFeatures = [
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "export-geojson"
   ];
 
-  cargoHash = "sha256-3gmsyITRdh46WCNVbereYW3HASu84/ZNCXZUTc9LAuA=";
+  cargoHash = "sha256-WBj9UkV9dejyxnaVAkJzAL+BWarKwMv0mdrHSw9XNys=";
 
   passthru.updateScript = nix-update-script { };
 
