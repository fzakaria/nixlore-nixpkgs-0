From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tyro: 0.9.27 -> 0.9.28
Date: Tue, 26 Aug 2025 09:38:46 +0000
Message-ID: <437064.patch.16e65393cf49@nixpkgs.nixlore.dev>
In-Reply-To: <437064@nixpkgs.nixlore.dev>
References: <437064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437064/commits/16e65393cf4921dbe61e0c75ee7473fe6302de33
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/brentyi/tyro/compare/v0.9.27...v0.9.28

Changelog: https://github.com/brentyi/tyro/releases/tag/v0.9.28
---
 pkgs/development/python-modules/tyro/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tyro/default.nix b/pkgs/development/python-modules/tyro/default.nix
index 6422a960ccd1..b59a5d1edf65 100644
--- a/pkgs/development/python-modules/tyro/default.nix
+++ b/pkgs/development/python-modules/tyro/default.nix
@@ -18,6 +18,7 @@
   flax,
   jax,
   ml-collections,
+  msgspec,
   omegaconf,
   pydantic,
   pytestCheckHook,
@@ -26,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "tyro";
-  version = "0.9.27";
+  version = "0.9.28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brentyi";
     repo = "tyro";
     tag = "v${version}";
-    hash = "sha256-2duLVdBwNpGWCV+WgtzyXjoVhukVjUUhIWXVBEk4QIA=";
+    hash = "sha256-dxciOLNxOjTTIm7P1XTRMgW1a6Sdbnfnqc0EEfyq7IM=";
   };
 
   build-system = [ hatchling ];
@@ -51,6 +52,7 @@ buildPythonPackage rec {
     flax
     jax
     ml-collections
+    msgspec
     omegaconf
     pydantic
     pytestCheckHook
