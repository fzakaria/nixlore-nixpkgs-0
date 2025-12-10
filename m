From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.doorbirdpy: 3.0.10 -> 3.0.11
Date: Wed, 10 Dec 2025 01:45:46 +0000
Message-ID: <469463.patch.7f4f09a49f9e@nixpkgs.nixlore.dev>
In-Reply-To: <469463@nixpkgs.nixlore.dev>
References: <469463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469463/commits/7f4f09a49f9ee1418eee1031868825a9367a44ea
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/klikini/doorbirdpy/-/compare/3.0.10...3.0.11

Changelog: https://gitlab.com/klikini/doorbirdpy/-/tags/3.0.11
---
 pkgs/development/python-modules/doorbirdpy/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/doorbirdpy/default.nix b/pkgs/development/python-modules/doorbirdpy/default.nix
index 118becabb980..431a62ef3fc8 100644
--- a/pkgs/development/python-modules/doorbirdpy/default.nix
+++ b/pkgs/development/python-modules/doorbirdpy/default.nix
@@ -12,22 +12,18 @@
 
 buildPythonPackage rec {
   pname = "doorbirdpy";
-  version = "3.0.10";
+  version = "3.0.11";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "klikini";
     repo = "doorbirdpy";
     tag = version;
-    hash = "sha256-7mA4yyvNPKOGb6Ap7kjCLhR7G1E1CQqgWCtAhciCnR4=";
+    hash = "sha256-2CKjcE3ABjSKWalsXggHFgilhDMAbP4VfkzVNzp7QoY=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "tenacity"
-  ];
-
   dependencies = [
     aiohttp
     tenacity
