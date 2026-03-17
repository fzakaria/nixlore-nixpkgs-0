From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jsonargparse: remove superfluous comments
Date: Tue, 17 Mar 2026 09:43:15 +0000
Message-ID: <500677.patch.17cb422d06f9@nixpkgs.nixlore.dev>
In-Reply-To: <500677@nixpkgs.nixlore.dev>
References: <500677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500677/commits/17cb422d06f90e3daa4ce6d917ada4d9eee89622
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonargparse/default.nix   | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/jsonargparse/default.nix b/pkgs/development/python-modules/jsonargparse/default.nix
index 81a9c418c156..c656d24a6554 100644
--- a/pkgs/development/python-modules/jsonargparse/default.nix
+++ b/pkgs/development/python-modules/jsonargparse/default.nix
@@ -1,29 +1,20 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonAtLeast,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  pyyaml,
-
-  # optional-dependencies
-
-  # tests
-
   argcomplete,
+  buildPythonPackage,
   docstring-parser,
+  fetchFromGitHub,
   fsspec,
   jsonnet,
   jsonschema,
   omegaconf,
   pytestCheckHook,
+  pythonAtLeast,
+  pyyaml,
   reconplogger,
   requests,
   ruyaml,
+  setuptools,
   toml,
   types-pyyaml,
   types-requests,
