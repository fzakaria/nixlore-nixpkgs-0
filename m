From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cramjam: 2.12.0 -> 2.12.1
Date: Tue, 25 Aug 2026 19:54:12 +0000
Message-ID: <556510.patch.7d7d342fdb7e@nixpkgs.nixlore.dev>
In-Reply-To: <556510@nixpkgs.nixlore.dev>
References: <556510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556510/commits/7d7d342fdb7e554807acfd0c7e493db82eb361d7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/milesgranger/cramjam/compare/v2.12.0...v2.12.1

Changelog: https://github.com/milesgranger/cramjam/releases/tag/v2.12.1
---
 pkgs/development/python-modules/cramjam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
index 9f91adccb604..8ce2f7ac4920 100644
--- a/pkgs/development/python-modules/cramjam/default.nix
+++ b/pkgs/development/python-modules/cramjam/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cramjam";
-  version = "2.12.0";
+  version = "2.12.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "milesgranger";
     repo = "cramjam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sjb1YBFJ26or4RiTA1G0UmVD6tyi9hNwBrde7E/WOes=";
+    hash = "sha256-aiXe19cDl4dsWJQO2z+PBXN8svGsHsykoLR6vKr8q0U=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
