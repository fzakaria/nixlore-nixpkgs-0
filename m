From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dissect-cobaltstrike: 1.2.1 -> 1.3.0
Date: Sun, 15 Nov 2026 11:27:36 +0000
Message-ID: <588555.patch.573e91978d9a@nixpkgs.nixlore.dev>
In-Reply-To: <588555@nixpkgs.nixlore.dev>
References: <588555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588555/commits/573e91978d9a504e2d6f2330966659d0b165e620
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fox-it/dissect.cobaltstrike/releases/tag/v1.3.0
---
 .../python-modules/dissect-cobaltstrike/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-cobaltstrike/default.nix b/pkgs/development/python-modules/dissect-cobaltstrike/default.nix
index 921d8e7cac75..997b0838868d 100644
--- a/pkgs/development/python-modules/dissect-cobaltstrike/default.nix
+++ b/pkgs/development/python-modules/dissect-cobaltstrike/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   dissect-cstruct,
+  dissect-executable,
   dissect-util,
   fetchFromGitHub,
   flow-record,
@@ -18,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "dissect-cobaltstrike";
-  version = "1.2.1";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.cobaltstrike";
     tag = "v${version}";
-    hash = "sha256-0Wi0H9jL7suF/d92Sg2LuE6M2EzbIWsEC7Jjd1eJGTw=";
+    hash = "sha256-j7aCTwt5VCvLs4v5np3rQDykxfh69cURtJFXnGlRahc=";
   };
 
   build-system = [
@@ -35,6 +36,7 @@ buildPythonPackage rec {
 
   dependencies = [
     dissect-cstruct
+    dissect-executable
     dissect-util
     lark
   ];
