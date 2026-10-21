From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.39.0 -> 0.40.0
Date: Wed, 21 Oct 2026 11:08:50 +0000
Message-ID: <576790.patch.043da791090c@nixpkgs.nixlore.dev>
In-Reply-To: <576790@nixpkgs.nixlore.dev>
References: <576790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576790/commits/043da791090c60314cfd41af12ac4619a71f2189
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.39.0...0.40.0

Changelog: https://github.com/rerun-io/rerun/blob/0.40.0/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix                          | 6 +++---
 pkgs/development/python-modules/rerun-notebook/default.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 5a531211b78c..e3f28f434ce5 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -41,7 +41,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.39.0";
+  version = "0.40.0";
 
   __structuredAttrs = true;
 
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-P3v+GhCBZfaym/yWnm9WP2y/0LSoW7wLYT6W5G4ZKF4=";
+    hash = "sha256-9IeWd2MsSKMabB6/mrlKGcMUjMUXXuWiEII7L85UkE0=";
   };
 
   # The path in `build.rs` is wrong for some reason, so we patch it to make the passthru tests work
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"rerun_sdk/rerun_cli/rerun"' '"rerun_sdk/rerun"'
   '';
 
-  cargoHash = "sha256-18fYxWQA68e1LNxtpT0HwsQ3pNykxk5nemHYvne71OQ=";
+  cargoHash = "sha256-AI6gNaiKN/1KYm+p9keXp/En8oFLMsDPerigEv8AvQA=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index 5f7b703d2191..048c756d9734 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-o21Ws8nP4BW7dF6w/lhDJKvdlMsvSMmfVyyK86Ccazc=";
+    hash = "sha256-CSy6mVZyvs6u03OAo4il9uW69jla+IjSqaK0/yn0Jqw=";
   };
 
   pythonRelaxDeps = [
