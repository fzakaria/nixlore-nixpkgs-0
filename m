From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.doclang: 0.7.3 -> 0.8.1
Date: Tue, 27 Oct 2026 01:06:28 +0000
Message-ID: <579475.patch.9c2197e8075a@nixpkgs.nixlore.dev>
In-Reply-To: <579475@nixpkgs.nixlore.dev>
References: <579475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579475/commits/9c2197e8075ade98448a0d475e82fa6ecd562431
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/doclang/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/doclang/default.nix b/pkgs/development/python-modules/doclang/default.nix
index 2d4d290d5794..12bb45649584 100644
--- a/pkgs/development/python-modules/doclang/default.nix
+++ b/pkgs/development/python-modules/doclang/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "doclang";
-  version = "0.7.3";
+  version = "0.8.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     owner = "doclang-project";
     repo = "doclang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U5QuYCTB2OTugfmvskMnoA71u1DUEVMZTi9H7C7PYEY=";
+    hash = "sha256-c/T1igyUVPoK5WC5NjQEHP8fLsNO473bgaAcUjrRiFw=";
   };
 
   build-system = [
@@ -59,7 +59,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "DocLang spec and reference toolkit";
     homepage = "https://github.com/doclang-project/doclang";
-    changelog = "https://github.com/doclang-project/doclang/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/doclang-project/doclang/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "doclang";
