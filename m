From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.orbax-checkpoint: 0.12.3 -> 0.12.5
Date: Tue, 22 Sep 2026 08:38:22 +0000
Message-ID: <565779.patch.2b5df9eee692@nixpkgs.nixlore.dev>
In-Reply-To: <565779@nixpkgs.nixlore.dev>
References: <565779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565779/commits/2b5df9eee69286f5356cb66e7e5cbecb59aba7d7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/orbax/compare/v0.12.3...v0.12.5

Changelog: https://github.com/google/orbax/blob/v0.12.5/checkpoint/CHANGELOG.md
---
 .../development/python-modules/orbax-checkpoint/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index 273d79ada312..634ac53be3fa 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -27,6 +27,7 @@
   # tests
   aiosqlite,
   chex,
+  cloudpickle,
   fastapi,
   google-cloud-logging,
   greenlet,
@@ -42,7 +43,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "orbax-checkpoint";
-  version = "0.12.3";
+  version = "0.12.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -50,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google";
     repo = "orbax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uyObu0UdXRN5KgJhTTdkL2vJEjF9Lh0oOjMZENH4zck=";
+    hash = "sha256-Lw1GXim5N1DjRfcZQ1lnUTaQ98RdaftMyqCPuSIBd8E=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/checkpoint";
@@ -80,6 +81,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     aiosqlite
     chex
+    cloudpickle
     fastapi
     google-cloud-logging
     greenlet
