From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.43.1 -> 0.43.2
Date: Mon, 16 Nov 2026 00:10:59 +0000
Message-ID: <588812.patch.077f28f61fe5@nixpkgs.nixlore.dev>
In-Reply-To: <588812@nixpkgs.nixlore.dev>
References: <588812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588812/commits/077f28f61fe596662f5191668d3e97ecfa40fe9c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.43.1...0.43.2

Changelog: https://github.com/rerun-io/rerun/blob/0.43.2/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix                          | 6 +++---
 pkgs/development/python-modules/rerun-notebook/default.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index df37c9ac06d4..93793938cc87 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -42,7 +42,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.43.1";
+  version = "0.43.2";
 
   __structuredAttrs = true;
 
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-EPeP9wQbodf+iX9FXYN+kWFhx2hCXmmdWbjfmvDwaPI=";
+    hash = "sha256-8rxmqpOZm8VS8sky71sh2eoUMrnlN8Ck/+g4PKJBGf4=";
   };
 
   postPatch =
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           'f"--config={WORKSPACE_ROOT / '"'"'.cargo/config.toml'"'"'}",'
     '';
 
-  cargoHash = "sha256-OLmTjnG7F8iCh8Me7i3bg9ql311uyCdhGE2CeDTXkyg=";
+  cargoHash = "sha256-qRBf5F5cse4s+Hd4uh+A2AEoQ11tQArpgcvRwkeRdmw=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index 9f9dfb49b508..cdc98e3a231b 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-PgGuwvUG7uMVcu1XJOTYIoAKYszYjanq0pRBHaGbCiw=";
+    hash = "sha256-kUrM+FCbd4xzXgT8JIHbRwnOgwYYPhepKix9hatdhb4=";
   };
 
   pythonRelaxDeps = [
