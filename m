From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-migrate: 1.0.7 -> 1.0.8
Date: Thu, 12 Nov 2026 05:30:42 +0000
Message-ID: <587029.patch.708680e5118b@nixpkgs.nixlore.dev>
In-Reply-To: <587029@nixpkgs.nixlore.dev>
References: <587029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587029/commits/708680e5118b2eec29023e73d2f41ea462d552c4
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
