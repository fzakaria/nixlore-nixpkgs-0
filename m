From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.45.0 -> 0.46.0
Date: Fri, 11 Dec 2026 11:06:22 +0000
Message-ID: <600731.patch.ba6e3c634aee@nixpkgs.nixlore.dev>
In-Reply-To: <600731@nixpkgs.nixlore.dev>
References: <600731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600731/commits/ba6e3c634aeeda325dbe87dcc39e6159130dbeb7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.45.0...0.46.0

Changelog: https://github.com/rerun-io/rerun/blob/0.46.0/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix                          | 6 +++---
 pkgs/development/python-modules/rerun-notebook/default.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 9925f720e9cb..9314b4b99636 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -42,7 +42,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.45.0";
+  version = "0.46.0";
 
   __structuredAttrs = true;
 
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-3bOyKw0vo4G6yEnfhIYxI+G6Gyhz1EpcjstuBzpEoiw=";
+    hash = "sha256-mwiQymMTAyxiJ9+62UzWh4Tjlg69DWnSvEX+vPKtSA4=";
   };
 
   postPatch =
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           'f"--config={WORKSPACE_ROOT / '"'"'.cargo/config.toml'"'"'}",'
     '';
 
-  cargoHash = "sha256-xEgsFnhyCKn3h29Enu9bjShXS3e0+WOmOfhJNYfFY/E=";
+  cargoHash = "sha256-loD6oTxTwK7yWpnU1siMDImckSM13Yq/iLTujfGdAFM=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index 148d3786615b..3abd4ee71ffb 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-xVXk322VMEPthmSr1me2q2HxJc2esfXgclt9jz6KDFU=";
+    hash = "sha256-KypVfJmtGw6HtRBi83+ujZQslKngE1N29iTsShb3Qh4=";
   };
 
   pythonRelaxDeps = [
