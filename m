From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.aiolibrenms: 0.0.4 -> 0.0.5
Date: Thu, 03 Dec 2026 01:24:34 +0000
Message-ID: <596878.patch.1ce0ecf9bdd9@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/1ce0ecf9bdd9518d2572d3815a209346eb23a626
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mib1185/aiolibrenms/compare/v0.0.4...v0.0.5

Changelog: https://github.com/mib1185/aiolibrenms/releases/tag/v0.0.5
---
 pkgs/development/python-modules/aiolibrenms/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiolibrenms/default.nix b/pkgs/development/python-modules/aiolibrenms/default.nix
index f5066be5a49a..60c00c4b1055 100644
--- a/pkgs/development/python-modules/aiolibrenms/default.nix
+++ b/pkgs/development/python-modules/aiolibrenms/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiolibrenms";
-  version = "0.0.4";
+  version = "0.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mib1185";
     repo = "aiolibrenms";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2f52QmCcwk5VX7+Wy21agNmkyjQ94jAs8P5v0n/DAHE=";
+    hash = "sha256-6YNt42DHPQ+pIX6//avSsAda9W0K4qVE103Zzup1QSM=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==84.0.0" setuptools
+      --replace-fail "setuptools==84.2.1" setuptools
   '';
 
   build-system = [ setuptools ];
