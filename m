From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkik: 2.2.3 -> 2.2.4
Date: Wed, 14 Oct 2026 05:04:10 +0000
Message-ID: <573892.patch.7bba76682e54@nixpkgs.nixlore.dev>
In-Reply-To: <573892@nixpkgs.nixlore.dev>
References: <573892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573892/commits/7bba76682e54cf77cf2dd43c6a9aafb8bc6272f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rk/rkik/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rk/rkik/package.nix b/pkgs/by-name/rk/rkik/package.nix
index 8b2bd476415e..fed85b721d47 100644
--- a/pkgs/by-name/rk/rkik/package.nix
+++ b/pkgs/by-name/rk/rkik/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rkik";
-  version = "2.2.3";
+  version = "2.2.4";
 
   src = fetchFromGitHub {
     owner = "aguacero7";
     repo = "rkik";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9zpa0YmMIxwyFTYYRBHkCmfdP5gN01OXzBHdVuqC+uM=";
+    hash = "sha256-fVwVcgoMZPRkDXSw53E8FJ9llHdAmJ+Q3JEzFE54AIw=";
   };
 
-  cargoHash = "sha256-Ub+fdaXrlz8wrUHOm7qInqNsLI5Hgb9Z22hcco9NeJE=";
+  cargoHash = "sha256-HbZr7/7K0lWenzpooEMNL8nZxQfehmPmg0N02Uxv8ZQ=";
 
   passthru.updateScript = nix-update-script { };
 
