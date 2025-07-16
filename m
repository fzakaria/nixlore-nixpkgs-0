From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypaperless: 4.1.1 -> 5.0.0
Date: Wed, 16 Jul 2025 04:34:50 +0000
Message-ID: <425676.patch.e40eecaf4f1e@nixpkgs.nixlore.dev>
In-Reply-To: <425676@nixpkgs.nixlore.dev>
References: <425676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425676/commits/e40eecaf4f1e87ff4bafc322906c6c47f2de6102
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tb1337/paperless-api/compare/refs/tags/v4.1.1...refs/tags/v5.0.0

Changelog: https://github.com/tb1337/paperless-api/releases/tag/v5.0.0
---
 pkgs/development/python-modules/pypaperless/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypaperless/default.nix b/pkgs/development/python-modules/pypaperless/default.nix
index d14b1104c1f6..ffbc40c6d872 100644
--- a/pkgs/development/python-modules/pypaperless/default.nix
+++ b/pkgs/development/python-modules/pypaperless/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pypaperless";
-  version = "4.1.1";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tb1337";
     repo = "paperless-api";
     tag = "v${version}";
-    hash = "sha256-q2LQiO/9AGROczcKrfatO3P96Fvkdn0HqEDlUbRfhaE=";
+    hash = "sha256-ItaHtAhLrrrLrem6gW5oRUqYIJAdhBJH+aig2cWN1a4=";
   };
 
   postPatch = ''
