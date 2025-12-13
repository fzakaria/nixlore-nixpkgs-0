From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.wrf-python: 1.4.0 -> 1.4.2
Date: Sat, 13 Dec 2025 22:10:36 +0000
Message-ID: <470554.patch.a725e9285f04@nixpkgs.nixlore.dev>
In-Reply-To: <470554@nixpkgs.nixlore.dev>
References: <470554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470554/commits/a725e9285f041c649b578c8b66e2b8e0c00be0da
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/wrf-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wrf-python/default.nix b/pkgs/development/python-modules/wrf-python/default.nix
index f2c4609b4510..7b0b942fa909 100644
--- a/pkgs/development/python-modules/wrf-python/default.nix
+++ b/pkgs/development/python-modules/wrf-python/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "wrf-python";
-  version = "1.4.0";
+  version = "1.4.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "NCAR";
     repo = "wrf-python";
     tag = "v${version}";
-    hash = "sha256-LvNorZ28j/O8fs9z6jhYWC8RcCDIwh7k5iR9iumCvnQ=";
+    hash = "sha256-4k0HsWIthFdkXQ5ld65vEcUtR1vqwKuH08lgQdcDh2E=";
   };
 
   nativeBuildInputs = [ gfortran ];
