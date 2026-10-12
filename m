From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.3.13 -> 2.3.14
Date: Mon, 12 Oct 2026 21:37:17 +0000
Message-ID: <573390.patch.9bd9f65a9601@nixpkgs.nixlore.dev>
In-Reply-To: <573390@nixpkgs.nixlore.dev>
References: <573390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573390/commits/9bd9f65a9601472bbc8e87668e8bbba5655e2cf2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.3.13...2.3.14

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.3.14
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index d8f9f2d27455..0335c940147d 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.3.13";
+  version = "2.3.14";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-G0lgTdeBVE1+ZTAJyP8XpYLkTZoKQGs2h/pVVkxsGOA=";
+    hash = "sha256-ltlxN0pt12DyEnXAimRiKx1qRLPZYPwosOB5tvq5Qew=";
   };
 
   build-system = [
