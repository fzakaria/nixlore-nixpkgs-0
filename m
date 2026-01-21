From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.executorch: relax scikit-learn dependency
Date: Wed, 21 Jan 2026 14:39:05 +0000
Message-ID: <482299.patch.cae93b248367@nixpkgs.nixlore.dev>
In-Reply-To: <482299@nixpkgs.nixlore.dev>
References: <482299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482299/commits/cae93b24836783e409a3b4521f578ec61f556e46
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/executorch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
index faf18e94ed5d..95d8a94df950 100644
--- a/pkgs/development/python-modules/executorch/default.nix
+++ b/pkgs/development/python-modules/executorch/default.nix
@@ -125,6 +125,7 @@ buildPythonPackage (finalAttrs: {
     "pytest-xdist"
   ];
   pythonRelaxDeps = [
+    "scikit-learn"
     "torchao"
   ];
   dependencies = [
