From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cramjam: 2.13.0 -> 2.14.0
Date: Mon, 19 Oct 2026 08:52:44 +0000
Message-ID: <575888.patch.c1b2af4da7d4@nixpkgs.nixlore.dev>
In-Reply-To: <575888@nixpkgs.nixlore.dev>
References: <575888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575888/commits/c1b2af4da7d4470d4e0338bc82d249de84975ee7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/milesgranger/cramjam/compare/v2.13.0...v2.14.0

Changelog: https://github.com/milesgranger/cramjam/releases/tag/v2.14.0
---
 pkgs/development/python-modules/cramjam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
index 27e77cb047a9..3dad097982ec 100644
--- a/pkgs/development/python-modules/cramjam/default.nix
+++ b/pkgs/development/python-modules/cramjam/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cramjam";
-  version = "2.13.0";
+  version = "2.14.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,12 +22,12 @@ buildPythonPackage (finalAttrs: {
     owner = "milesgranger";
     repo = "cramjam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sdmIcRSy2nJcqV9NGzBYt0J6R9Qs7zkVfXFG9CqoMs4=";
+    hash = "sha256-7cxfMPiBSgh9CkjEA+FwTxWalvkdJZlRT5VMR7c5JXw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname src version;
-    hash = "sha256-L+OsrsAlA0B42wgAPAPFHI8ebGx6SYZlEkMLWQQFGxA=";
+    hash = "sha256-PyeCpI3HiNF6wD20pE8mT/b6CSw6WF7R215FueinQBU=";
   };
 
   nativeBuildInputs = [
