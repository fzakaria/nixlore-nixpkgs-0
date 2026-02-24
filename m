From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.azure-kusto-data: unpon ijson
Date: Tue, 24 Feb 2026 14:17:00 +0000
Message-ID: <493678.patch.b5eb9eaf5774@nixpkgs.nixlore.dev>
In-Reply-To: <493678@nixpkgs.nixlore.dev>
References: <493678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493678/commits/b5eb9eaf577426c9aae8d8384a066dcaf6c5d2d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-kusto-data/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/azure-kusto-data/default.nix b/pkgs/development/python-modules/azure-kusto-data/default.nix
index 678d5bfa09e3..e12333d8b9f3 100644
--- a/pkgs/development/python-modules/azure-kusto-data/default.nix
+++ b/pkgs/development/python-modules/azure-kusto-data/default.nix
@@ -39,6 +39,10 @@ buildPythonPackage rec {
 
   build-system = [ uv-build ];
 
+  pythonRelaxDeps = [
+    "ijson"
+  ];
+
   dependencies = [
     azure-core
     azure-identity
