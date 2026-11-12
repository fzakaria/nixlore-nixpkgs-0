From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.42.0 -> 0.43.1
Date: Thu, 12 Nov 2026 09:43:08 +0000
Message-ID: <587092.patch.2e6fd4095f7d@nixpkgs.nixlore.dev>
In-Reply-To: <587092@nixpkgs.nixlore.dev>
References: <587092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587092/commits/2e6fd4095f7dd81b9fb45c89a73c3a89dcfbae73
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.42.0...0.43.1

Changelog: https://github.com/rerun-io/rerun/blob/0.43.1/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix                          | 6 +++---
 pkgs/development/python-modules/rerun-notebook/default.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 5a0d3703dafb..df37c9ac06d4 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -42,7 +42,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.42.0";
+  version = "0.43.1";
 
   __structuredAttrs = true;
 
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-9/6EHSYClMGvJHqKzEys7eylPJCm0Xv1mRsMmyPgdP0=";
+    hash = "sha256-EPeP9wQbodf+iX9FXYN+kWFhx2hCXmmdWbjfmvDwaPI=";
   };
 
   postPatch =
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           'f"--config={WORKSPACE_ROOT / '"'"'.cargo/config.toml'"'"'}",'
     '';
 
-  cargoHash = "sha256-qKGcGg0GFheV2DF5nKVAIFVpSdo63EsCOQb3QLZQuUw=";
+  cargoHash = "sha256-OLmTjnG7F8iCh8Me7i3bg9ql311uyCdhGE2CeDTXkyg=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index 66b1c58a3dce..9f9dfb49b508 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-5e4TdG0g5J136W2uvTBL6TQPD3tKRmsNuwmAUbIpQao=";
+    hash = "sha256-PgGuwvUG7uMVcu1XJOTYIoAKYszYjanq0pRBHaGbCiw=";
   };
 
   pythonRelaxDeps = [
