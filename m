From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3packages.datashader: 0.18.2 -> 0.19.0
Date: Sun, 22 Mar 2026 16:53:15 +0000
Message-ID: <502246.patch.947b87329ccc@nixpkgs.nixlore.dev>
In-Reply-To: <502246@nixpkgs.nixlore.dev>
References: <502246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502246/commits/947b87329ccc46ee883b65c07d7bc6be8910a7c4
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datashader/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datashader/default.nix b/pkgs/development/python-modules/datashader/default.nix
index 6c60062871df..2a83a163c223 100644
--- a/pkgs/development/python-modules/datashader/default.nix
+++ b/pkgs/development/python-modules/datashader/default.nix
@@ -5,6 +5,7 @@
   hatchling,
   hatch-vcs,
   colorcet,
+  hypothesis,
   multipledispatch,
   numba,
   numpy,
@@ -23,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "datashader";
-  version = "0.18.2";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "holoviz";
     repo = "datashader";
     tag = "v${version}";
-    hash = "sha256-ad1L0QyqLtMafFr+ZK1dItlFuPQZ0Caa96RgkLsqNkA=";
+    hash = "sha256-Pc2mORxJA2JKioIzuBYU/LjUkij6ecqQh6tN/8z9ttI=";
   };
 
   build-system = [
@@ -57,6 +58,7 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-xdist
     writableTmpDirAsHomeHook
+    hypothesis
   ];
 
   disabledTestPaths = [
