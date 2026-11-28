From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyytlounge: 3.4.0 -> 3.6.0
Date: Sat, 28 Nov 2026 17:19:15 +0000
Message-ID: <594645.patch.0bc1b1d5c8a3@nixpkgs.nixlore.dev>
In-Reply-To: <594645@nixpkgs.nixlore.dev>
References: <594645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594645/commits/0bc1b1d5c8a39d240104ecd69e52832eaabb0fa5
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyytlounge/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyytlounge/default.nix b/pkgs/development/python-modules/pyytlounge/default.nix
index 18d83566cf2a..7c274de5e002 100644
--- a/pkgs/development/python-modules/pyytlounge/default.nix
+++ b/pkgs/development/python-modules/pyytlounge/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyytlounge";
-  version = "3.4.0";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "FabioGNR";
     repo = "pyytlounge";
     tag = "v${version}";
-    hash = "sha256-61RHCpkn5HLV3P5ZWQBXQOIsC3CdL33wHW1ga7WM4FI=";
+    hash = "sha256-3svUxE3WK07VZww5T5R8DLjY6/LYlIpL2NPNN7lgDbI=";
   };
 
   build-system = [ hatchling ];
@@ -33,6 +33,10 @@ buildPythonPackage rec {
     pytest-asyncio
   ];
 
+  pytestFlags = [
+    "tests/"
+  ];
+
   meta = {
     description = "Python YouTube Lounge API";
     homepage = "https://github.com/FabioGNR/pyytlounge";
