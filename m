From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.pytenable: organize imports
Date: Thu, 12 Mar 2026 22:03:26 +0000
Message-ID: <499385.patch.2f9ba4329f3e@nixpkgs.nixlore.dev>
In-Reply-To: <499385@nixpkgs.nixlore.dev>
References: <499385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499385/commits/2f9ba4329f3e54a371c8dadc11080a1a986fc771
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytenable/default.nix      | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
index 9a9e0204176e..6fdeb32ec110 100644
--- a/pkgs/development/python-modules/pytenable/default.nix
+++ b/pkgs/development/python-modules/pytenable/default.nix
@@ -1,28 +1,34 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   cryptography,
   defusedxml,
-  fetchFromGitHub,
   gql,
   graphql-core,
   marshmallow,
-  pydantic-extra-types,
   pydantic,
-  pytest-cov-stub,
-  pytest-datafiles,
-  pytest-vcr,
-  pytestCheckHook,
+  pydantic-extra-types,
   python-box,
   python-dateutil,
-  requests-pkcs12,
-  requests-toolbelt,
   requests,
-  responses,
+  requests-toolbelt,
   restfly,
   semver,
-  setuptools,
   typing-extensions,
+
+  # tests
+  pytest-cov-stub,
+  pytest-datafiles,
+  pytest-vcr,
+  pytestCheckHook,
+  requests-pkcs12,
+  responses,
 }:
 
 buildPythonPackage rec {
