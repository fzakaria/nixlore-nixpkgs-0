From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python3Packages.setuptools-gettext: 0.1.18 -> 0.1.19
Date: Wed, 18 Nov 2026 14:43:35 +0000
Message-ID: <589941.patch.a64148bb6236@nixpkgs.nixlore.dev>
In-Reply-To: <589941@nixpkgs.nixlore.dev>
References: <589941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589941/commits/a64148bb623659f7c67934de3125061a3df192ef
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/breezy-team/setuptools-gettext/compare/v0.1.18...v0.1.19

Changelog: https://github.com/breezy-team/setuptools-gettext/releases/tag/v0.1.19
---
 pkgs/development/python-modules/setuptools-gettext/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/setuptools-gettext/default.nix b/pkgs/development/python-modules/setuptools-gettext/default.nix
index 2b36b62462a0..c09112665584 100644
--- a/pkgs/development/python-modules/setuptools-gettext/default.nix
+++ b/pkgs/development/python-modules/setuptools-gettext/default.nix
@@ -5,6 +5,7 @@
   gettext,
   pytestCheckHook,
   setuptools,
+  translate-toolkit,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -23,6 +24,8 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ setuptools ];
 
+  optional-dependencies.translate-toolkit = [ translate-toolkit ];
+
   pythonImportsCheck = [ "setuptools_gettext" ];
 
   nativeCheckInputs = [
