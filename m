From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.numpyro: 0.19.0 -> 0.20.0
Date: Sun, 01 Feb 2026 12:19:13 +0000
Message-ID: <485916.patch.bb6b2990063f@nixpkgs.nixlore.dev>
In-Reply-To: <485916@nixpkgs.nixlore.dev>
References: <485916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485916/commits/bb6b2990063fd172dc03fbbb09ac2c1aff86433d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pyro-ppl/numpyro/releases/tag/0.20.0
---
 .../python-modules/numpyro/default.nix        | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 45c0135317b7..2512a9d2497c 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -2,30 +2,24 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  jax,
-  jaxlib,
-  multipledispatch,
-  numpy,
-  tqdm,
-
-  # tests
   dm-haiku,
   equinox,
+  fetchFromGitHub,
   flax,
   funsor,
   graphviz,
+  jax,
+  jaxlib,
+  multipledispatch,
+  numpy,
   optax,
   pyro-api,
   pytest-xdist,
   pytestCheckHook,
   scikit-learn,
+  setuptools,
   tensorflow-probability,
+  tqdm,
 }:
 
 buildPythonPackage (finalAttrs: {
