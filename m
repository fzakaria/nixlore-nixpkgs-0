From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.icmplib: remove unused dependencies
Date: Fri, 06 Feb 2026 02:11:39 +0000
Message-ID: <487498.patch.2fcef50ff098@nixpkgs.nixlore.dev>
In-Reply-To: <487498@nixpkgs.nixlore.dev>
References: <487498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487498/commits/2fcef50ff09803a0c5d988a34aa8b31a5985438d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icmplib/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/icmplib/default.nix b/pkgs/development/python-modules/icmplib/default.nix
index 6348db3593ef..73214a18040a 100644
--- a/pkgs/development/python-modules/icmplib/default.nix
+++ b/pkgs/development/python-modules/icmplib/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pbr,
-  requests,
 }:
 
 buildPythonPackage rec {
@@ -18,11 +16,6 @@ buildPythonPackage rec {
     hash = "sha256-PnBcGiUvftz/KYg9Qd2GaIcF3OW4lYH301uI5/M5CBI=";
   };
 
-  propagatedBuildInputs = [
-    pbr
-    requests
-  ];
-
   # Project has no tests
   doCheck = false;
   pythonImportsCheck = [ "icmplib" ];
