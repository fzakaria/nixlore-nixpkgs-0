From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linkchecker: 10.2.1 -> 10.6.0
Date: Thu, 07 Aug 2025 10:08:17 +0000
Message-ID: <431710.patch.3d239c0db182@nixpkgs.nixlore.dev>
In-Reply-To: <431710@nixpkgs.nixlore.dev>
References: <431710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431710/commits/3d239c0db1827f7464ecc1ec06b5e654f7d8a0ad
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkchecker/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/linkchecker/package.nix b/pkgs/by-name/li/linkchecker/package.nix
index 12f5b5d6fef3..1395dfba23ba 100644
--- a/pkgs/by-name/li/linkchecker/package.nix
+++ b/pkgs/by-name/li/linkchecker/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "linkchecker";
-  version = "10.2.1";
+  version = "10.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "linkchecker";
     repo = "linkchecker";
     tag = "v${version}";
-    hash = "sha256-z7Qp74cai8GfsxB4n9dSCWQepp0/4PimFiRJQBaVSoo=";
+    hash = "sha256-CzDShtqcGO2TP5qNVf2zkI3Yyh80I+pSVIFzmi3AaGQ=";
   };
 
   nativeBuildInputs = [ gettext ];
@@ -46,11 +46,6 @@ python3.pkgs.buildPythonApplication rec {
     "test_itms_services" # uses sys.version_info for conditional testing
   ];
 
-  disabledTestPaths = [
-    "tests/checker/telnetserver.py"
-    "tests/checker/test_telnet.py"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
