From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-migrate-enterprise: 1.0.8 -> 1.0.9
Date: Mon, 30 Nov 2026 04:05:53 +0000
Message-ID: <595364.patch.b09874853226@nixpkgs.nixlore.dev>
In-Reply-To: <595364@nixpkgs.nixlore.dev>
References: <595364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595364/commits/b09874853226751f08f9df23f4fb11ea2f97546a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-migrate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
index 6dadb9584a80..d2c6e8c8295b 100644
--- a/pkgs/by-name/st/stalwart-migrate/package.nix
+++ b/pkgs/by-name/st/stalwart-migrate/package.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart-migrate" + lib.optionalString withEnterprise "-${variant}";
-  version = "1.0.8";
+  version = "1.0.9";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "stalwart-migrate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EWMrRE41RsDeFCS9cpmqRRNWqGYYd5gqXD5WPKaoUHk=";
+    hash = "sha256-gw0P3WbqCih7Vp/4jr19bJ/5N5lZHERZJsuRM6xiuus=";
   };
 
-  cargoHash = "sha256-OL4wSnAnDmuqVY2Nx9Oa1XqCP1twLDNEMeOx7mVrKfM=";
+  cargoHash = "sha256-VKbl7EoOQHk6OszygKW+vnuPOzjNVh9A5F3BO7k6Jfg=";
 
   __structuredAttrs = true;
   strictDeps = true;
