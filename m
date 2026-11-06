From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.3.24 -> 2.3.25
Date: Fri, 06 Nov 2026 17:08:52 +0000
Message-ID: <584090.patch.bc2d880be505@nixpkgs.nixlore.dev>
In-Reply-To: <584090@nixpkgs.nixlore.dev>
References: <584090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584090/commits/bc2d880be5054595c5f4c491856cd41ee90e20d9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.3.24...2.3.25

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.3.25
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index f75fe77d754f..f5b90c07343b 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.3.24";
+  version = "2.3.25";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-hnkb3xMbhf1RSKJMuCrQdJvYGTjb+uJsl3xtcsBc/9A=";
+    hash = "sha256-513yiFwGPzpE/b58A03+6OZW9TwiFIEKGCyw+1sH8wA=";
   };
 
   build-system = [
