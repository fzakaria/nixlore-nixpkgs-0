From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-migrate-enterprise: 1.0.7 -> 1.0.8
Date: Thu, 12 Nov 2026 05:36:26 +0000
Message-ID: <587033.patch.0ec6f869d672@nixpkgs.nixlore.dev>
In-Reply-To: <587033@nixpkgs.nixlore.dev>
References: <587033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587033/commits/0ec6f869d6725ca9fcf9380264365b39c99a9837
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-migrate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
index dcacf8c0bac9..6dadb9584a80 100644
--- a/pkgs/by-name/st/stalwart-migrate/package.nix
+++ b/pkgs/by-name/st/stalwart-migrate/package.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart-migrate" + lib.optionalString withEnterprise "-${variant}";
-  version = "1.0.7";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "stalwart-migrate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0K4nlQEPocrl612JN8T5nyDU9ddAG4X8J7D6vcU52dk=";
+    hash = "sha256-EWMrRE41RsDeFCS9cpmqRRNWqGYYd5gqXD5WPKaoUHk=";
   };
 
-  cargoHash = "sha256-AUws5yo7GqC0G7UHgylClVlcgbzC4JPXkqI0KmghHiI=";
+  cargoHash = "sha256-OL4wSnAnDmuqVY2Nx9Oa1XqCP1twLDNEMeOx7mVrKfM=";
 
   __structuredAttrs = true;
   strictDeps = true;
