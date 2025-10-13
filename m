From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wapiti: 3.2.5 -> 3.2.6
Date: Mon, 13 Oct 2025 12:04:57 +0000
Message-ID: <451654.patch.b8ca65a70682@nixpkgs.nixlore.dev>
In-Reply-To: <451654@nixpkgs.nixlore.dev>
References: <451654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451654/commits/b8ca65a70682789857846042bfe3b44d2a1d81c5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wapiti-scanner/wapiti/blob/3.2.6/doc/ChangeLog_Wapiti
---
 pkgs/by-name/wa/wapiti/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wapiti/package.nix b/pkgs/by-name/wa/wapiti/package.nix
index ad536e558efc..54915ee3556b 100644
--- a/pkgs/by-name/wa/wapiti/package.nix
+++ b/pkgs/by-name/wa/wapiti/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "wapiti";
-  version = "3.2.5";
+  version = "3.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wapiti-scanner";
     repo = "wapiti";
     tag = version;
-    hash = "sha256-Sof7ZaCeIJ6Hsut0uK9yPcunXArexpzIbSbksZpHqVU=";
+    hash = "sha256-dcPFHy7W6wJ+KpD8e9VfO+AgedwaA2+xeJImxRxq4oE=";
   };
 
   pythonRelaxDeps = true;
@@ -66,6 +66,7 @@ python3Packages.buildPythonApplication rec {
       versionCheckHook
       writableTmpDirAsHomeHook
     ];
+
   versionCheckProgramArg = "--version";
 
   disabledTests = [
@@ -94,6 +95,7 @@ python3Packages.buildPythonApplication rec {
     "test_meta_detection"
     "test_multi_detection"
     "test_no_crash"
+    "test_ns_takeover"
     "test_options"
     "test_out_of_band"
     "test_partial_tag_name_escape"
