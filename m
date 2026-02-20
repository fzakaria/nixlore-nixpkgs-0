From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bambi: relax sparse dep
Date: Fri, 20 Feb 2026 12:56:01 +0000
Message-ID: <492455.patch.43bb25cc12ac@nixpkgs.nixlore.dev>
In-Reply-To: <492455@nixpkgs.nixlore.dev>
References: <492455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492455/commits/43bb25cc12ac4f3fdc4e2827820460b5a77cacd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bambi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index 238901ec4cde..1c18a6c6bc9f 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -41,6 +41,9 @@ buildPythonPackage (finalAttrs: {
     setuptools-scm
   ];
 
+  pythonRelaxDeps = [
+    "sparse"
+  ];
   dependencies = [
     arviz-plots
     formulae
