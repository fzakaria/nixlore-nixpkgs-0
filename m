From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.dissect: 3.19 -> 3.20.1
Date: Tue, 23 Sep 2025 15:18:15 +0000
Message-ID: <445562.patch.bcb4de35b09e@nixpkgs.nixlore.dev>
In-Reply-To: <445562@nixpkgs.nixlore.dev>
References: <445562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445562/commits/bcb4de35b09e4a0f1a73d72eaf1b131d86b1d35c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: fox-it/dissect@3.19...3.20.1

Changelog: https://github.com/fox-it/dissect/releases/tag/3.20.1
---
 pkgs/development/python-modules/dissect/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect/default.nix b/pkgs/development/python-modules/dissect/default.nix
index 22d017e2bb1c..0015349fb296 100644
--- a/pkgs/development/python-modules/dissect/default.nix
+++ b/pkgs/development/python-modules/dissect/default.nix
@@ -5,6 +5,7 @@
   dissect-btrfs,
   dissect-cim,
   dissect-clfs,
+  dissect-cramfs,
   dissect-cstruct,
   dissect-esedb,
   dissect-etl,
@@ -37,7 +38,7 @@
 
 buildPythonPackage rec {
   pname = "dissect";
-  version = "3.19";
+  version = "3.20.1";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -46,7 +47,7 @@ buildPythonPackage rec {
     owner = "fox-it";
     repo = "dissect";
     tag = version;
-    hash = "sha256-eEiWKblhJPkZuxJvwJnHtxwvJ9uhXIkS56CeRtmEfkU=";
+    hash = "sha256-Zc9NBrRDbSP5Yk3gJoMG+6nAGFxBHiPKvvfQLMcu+tk=";
   };
 
   pythonRelaxDeps = true;
@@ -61,6 +62,7 @@ buildPythonPackage rec {
     dissect-btrfs
     dissect-cim
     dissect-clfs
+    dissect-cramfs
     dissect-cstruct
     dissect-esedb
     dissect-etl
