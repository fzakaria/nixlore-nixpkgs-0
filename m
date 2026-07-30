From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.jax-tap: 0.3.0 -> 0.3.1
Date: Thu, 30 Jul 2026 12:23:54 +0000
Message-ID: <547383.patch.62dc8d8c5d29@nixpkgs.nixlore.dev>
In-Reply-To: <547383@nixpkgs.nixlore.dev>
References: <547383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547383/commits/62dc8d8c5d295b8aee1e36e5fa9e1b7f3b7ad58d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arcueil/jax-tap/compare/v0.3.0...v0.3.1

Changelog: https://github.com/arcueil/jax-tap/blob/v0.3.1/CHANGELOG.md
---
 pkgs/development/python-modules/jax-tap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jax-tap/default.nix b/pkgs/development/python-modules/jax-tap/default.nix
index 1a4dcb5e2972..a92bbea958f9 100644
--- a/pkgs/development/python-modules/jax-tap/default.nix
+++ b/pkgs/development/python-modules/jax-tap/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jax-tap";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "arcueil";
     repo = "jax-tap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B6Y8+9FXLhHZwQ9ayomffP3P7Uz7zuL52oxzJwCE2hM=";
+    hash = "sha256-xMBiEuACoPFSIlhR+/k4dBCGxqDqN7jkioSmsBlpWYk=";
   };
 
   build-system = [
