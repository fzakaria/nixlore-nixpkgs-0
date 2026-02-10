From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.facedancer: 3.1.1 -> 3.1.2
Date: Tue, 10 Feb 2026 22:33:09 +0000
Message-ID: <489229.patch.5a84abebfb8e@nixpkgs.nixlore.dev>
In-Reply-To: <489229@nixpkgs.nixlore.dev>
References: <489229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489229/commits/5a84abebfb8e7cfc31fa4d054aa314dbb3b77e11
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/facedancer/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/facedancer/default.nix b/pkgs/development/python-modules/facedancer/default.nix
index 0cf4acd33a08..71b7c3c2bb23 100644
--- a/pkgs/development/python-modules/facedancer/default.nix
+++ b/pkgs/development/python-modules/facedancer/default.nix
@@ -6,19 +6,20 @@
   pyserial,
   prompt-toolkit,
   libusb1,
+  hid-parser,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "facedancer";
-  version = "3.1.1";
+  version = "3.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "greatscottgadgets";
     repo = "facedancer";
     tag = version;
-    hash = "sha256-Qe8DPUKwlukPftc7SOZIcY/do/14UdS61WH0g5dFeMI=";
+    hash = "sha256-CJU+ltQ+bWBK5AGS2WMR5RMx4UblknrCAMZyIAG/1bQ=";
   };
 
   postPatch = ''
@@ -36,6 +37,7 @@ buildPythonPackage rec {
     pyserial
     prompt-toolkit
     libusb1
+    hid-parser
   ];
 
   pythonImportsCheck = [
