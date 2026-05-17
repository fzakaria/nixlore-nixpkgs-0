From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvitop: 1.6.2 -> 1.7.0
Date: Sun, 17 May 2026 11:50:58 +0000
Message-ID: <521233.patch.620a972ce8db@nixpkgs.nixlore.dev>
In-Reply-To: <521233@nixpkgs.nixlore.dev>
References: <521233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521233/commits/620a972ce8db8a98a2fa13ea3d3c85ddddc0c9cb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XuehaiPan/nvitop/compare/v1.6.2...v1.7.0

Changelog: https://github.com/XuehaiPan/nvitop/releases/tag/v1.7.0
---
 pkgs/by-name/nv/nvitop/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvitop/package.nix b/pkgs/by-name/nv/nvitop/package.nix
index 7c6e36c6866c..e1c021b739cf 100644
--- a/pkgs/by-name/nv/nvitop/package.nix
+++ b/pkgs/by-name/nv/nvitop/package.nix
@@ -7,14 +7,15 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nvitop";
-  version = "1.6.2";
+  version = "1.7.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "XuehaiPan";
     repo = "nvitop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CaQO20PF/fVGybyrt2OGASYsKAJsmJkOGis1ff/OOIs=";
+    hash = "sha256-If32hdXWABv8UgSrUlarelQxZEe1h0B3poAAxuN/tN0=";
   };
 
   build-system = with python3Packages; [ setuptools ];
