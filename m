From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.pytrydan: 1.0.4 -> 1.0.5
Date: Fri, 07 Aug 2026 20:59:31 +0000
Message-ID: <550308.patch.d03ca34df8d1@nixpkgs.nixlore.dev>
In-Reply-To: <550308@nixpkgs.nixlore.dev>
References: <550308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550308/commits/d03ca34df8d10cbecedb8f5bc1ec2a70f6e2af71
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dgomes/pytrydan/compare/v1.0.4...v1.0.5

Changelog: https://github.com/dgomes/pytrydan/blob/v1.0.5/CHANGELOG.md
---
 pkgs/development/python-modules/pytrydan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytrydan/default.nix b/pkgs/development/python-modules/pytrydan/default.nix
index 2d4f50ef776a..0bf5c31af538 100644
--- a/pkgs/development/python-modules/pytrydan/default.nix
+++ b/pkgs/development/python-modules/pytrydan/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytrydan";
-  version = "1.0.4";
+  version = "1.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dgomes";
     repo = "pytrydan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4+bTRdU8XSxs9Lnh2tSp5i9px+2F80PnnULHYJVeEfE=";
+    hash = "sha256-sWGY7mfHJ+j2C8WAQYXD+cas+0gmsaRrt6PeetWWKV0=";
   };
 
   pythonRelaxDeps = [ "tenacity" ];
