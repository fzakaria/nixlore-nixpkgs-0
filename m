From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.outlines: relax outlines-core dep
Date: Fri, 02 Jan 2026 21:52:26 +0000
Message-ID: <476381.patch.fddf57532816@nixpkgs.nixlore.dev>
In-Reply-To: <476381@nixpkgs.nixlore.dev>
References: <476381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476381/commits/fddf575328160a58ed1e1a47ddc547a0e2237c0f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/outlines/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
index eed4b70dc26d..c954547e11ec 100644
--- a/pkgs/development/python-modules/outlines/default.nix
+++ b/pkgs/development/python-modules/outlines/default.nix
@@ -58,6 +58,9 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  pythonRelaxDeps = [
+    "outlines_core"
+  ];
   dependencies = [
     cloudpickle
     datasets
