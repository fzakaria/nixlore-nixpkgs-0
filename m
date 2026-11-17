From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.3.29 -> 2.3.30
Date: Tue, 17 Nov 2026 23:45:17 +0000
Message-ID: <589687.patch.7f5090d38ef4@nixpkgs.nixlore.dev>
In-Reply-To: <589687@nixpkgs.nixlore.dev>
References: <589687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589687/commits/7f5090d38ef4a06f00309526a29f062540d8b627
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.3.29...2.3.30

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.3.30
---
 pkgs/development/python-modules/mhcflurry/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 3a1a031f93dc..57181bac91b1 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -11,6 +11,7 @@
   ahocorasick-rs,
   appdirs,
   argcomplete,
+  filelock,
   matplotlib,
   mhcgnomes,
   numpy,
@@ -30,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.3.29";
+  version = "2.3.30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-VJ0JULgJhUE6NlJGlr70QVEtOSqetutBTzDbLlc0fPw=";
+    hash = "sha256-0WsDL6BQZB8Hyzj5oxtfsF1Jxt2HP/jo6UNUGbcNoZs=";
   };
 
   build-system = [
@@ -48,6 +49,7 @@ buildPythonPackage (finalAttrs: {
     ahocorasick-rs
     appdirs
     argcomplete
+    filelock
     matplotlib
     mhcgnomes
     numpy
