From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pymc: relax pytensor dep
Date: Sat, 24 Jan 2026 01:10:05 +0000
Message-ID: <483233.patch.7d2ebeab5d21@nixpkgs.nixlore.dev>
In-Reply-To: <483233@nixpkgs.nixlore.dev>
References: <483233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483233/commits/7d2ebeab5d21cb8fd5784af59a2f5850675921ed
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index 400e9304d761..b82016a48fb6 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -38,6 +38,9 @@ buildPythonPackage (finalAttrs: {
     versioneer
   ];
 
+  pythonRelaxDeps = [
+    "pytensor"
+  ];
   dependencies = [
     arviz
     cachetools
