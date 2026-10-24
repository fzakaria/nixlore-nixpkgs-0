From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyroute2: 0.9.6 -> 0.9.7
Date: Sat, 24 Oct 2026 19:38:49 +0000
Message-ID: <578463.patch.e52de6ea97ed@nixpkgs.nixlore.dev>
In-Reply-To: <578463@nixpkgs.nixlore.dev>
References: <578463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578463/commits/e52de6ea97ed14f6818b5102dfa3f0f6386595bd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/svinota/pyroute2/compare/0.9.6...0.9.7

Changelog: https://github.com/svinota/pyroute2/blob/0.9.7/CHANGELOG.rst
---
 pkgs/development/python-modules/pyroute2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyroute2/default.nix b/pkgs/development/python-modules/pyroute2/default.nix
index 9ef49807e44d..605f1e9fdc32 100644
--- a/pkgs/development/python-modules/pyroute2/default.nix
+++ b/pkgs/development/python-modules/pyroute2/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyroute2";
-  version = "0.9.6";
+  version = "0.9.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "svinota";
     repo = "pyroute2";
     tag = finalAttrs.version;
-    hash = "sha256-ZseZQFiR+btDsR+ozcd8DBp0vsNTb6tIzaArQfOk7CI=";
+    hash = "sha256-vMgEsYChuHc1FjgcEuxpWOMtIvYRvzQvRppivOU9Pvg=";
   };
 
   build-system = [ setuptools ];
