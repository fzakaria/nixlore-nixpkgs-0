From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.bsuite: sort inputs
Date: Sun, 18 Oct 2026 12:53:58 +0000
Message-ID: <575599.patch.949616e27c84@nixpkgs.nixlore.dev>
In-Reply-To: <575599@nixpkgs.nixlore.dev>
References: <575599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575599/commits/949616e27c841e91eed6c4d12917472198ba16ed
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bsuite/default.nix         | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
index 4bfe96128888..783ddc125d1c 100644
--- a/pkgs/development/python-modules/bsuite/default.nix
+++ b/pkgs/development/python-modules/bsuite/default.nix
@@ -1,30 +1,36 @@
 {
   lib,
-  absl-py,
   buildPythonPackage,
-  distrax,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  absl-py,
   dm-env,
-  dm-haiku,
-  dm-sonnet,
   dm-tree,
-  fetchpatch,
-  fetchPypi,
   frozendict,
   gym,
   matplotlib,
   mizani,
-  optax,
   pandas,
   patsy,
   plotnine,
-  pytestCheckHook,
-  rlax,
   scikit-image,
   scipy,
-  setuptools,
   statsmodels,
-  tensorflow-probability,
   termcolor,
+
+  # tests
+  distrax,
+  dm-haiku,
+  dm-sonnet,
+  fetchPypi,
+  fetchpatch,
+  optax,
+  pytestCheckHook,
+  rlax,
+  tensorflow-probability,
 }:
 
 buildPythonPackage (finalAttrs: {
