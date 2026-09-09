From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.beets: 2.13.1 -> 2.14.1
Date: Wed, 09 Sep 2026 15:47:19 +0000
Message-ID: <561639.patch.4726bd6b2528@nixpkgs.nixlore.dev>
In-Reply-To: <561639@nixpkgs.nixlore.dev>
References: <561639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561639/commits/4726bd6b252861458c056993c8086decfaf7aaf4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/beetbox/beets/compare/v2.13.1...v2.14.1

Add py7zr optional test dependency, see:

https://github.com/beetbox/beets/commit/436f3a579f1f53632defbcbd95ec49d40615df9e
---
 pkgs/development/python-modules/beets/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 4a82ae57360d..f4747e6363e3 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -94,6 +94,7 @@
   pytest-factoryboy,
   pytest-flask,
   mock,
+  py7zr,
   rarfile,
   responses,
   requests-mock,
@@ -114,12 +115,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "beets";
-  version = "2.13.1";
+  version = "2.14.1";
   src = fetchFromGitHub {
     owner = "beetbox";
     repo = "beets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f25Uv7PRKBFUWah6pvEwwTFjxXKQfmAP2fyTNFJyWB0=";
+    hash = "sha256-elKifMiy0uYPkoIVedqpL7QSjLBKIHz5CIEylVmsTxk=";
   };
   pyproject = true;
 
@@ -185,6 +186,7 @@ buildPythonPackage (finalAttrs: {
     pytest-factoryboy
     pytest-flask
     mock
+    py7zr
     rarfile
     responses
     requests-mock
