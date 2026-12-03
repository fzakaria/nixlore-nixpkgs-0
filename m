From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.midea-local: 15.2.1 -> 15.4.0
Date: Thu, 03 Dec 2026 01:25:13 +0000
Message-ID: <596878.patch.906ee66b3a26@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/906ee66b3a2683ac211041cfc0eb33648f9b554e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/midea-lan/midea-local/compare/v15.2.1...v15.4.0

Changelog: https://github.com/midea-lan/midea-local/releases/tag/v15.4.0
---
 pkgs/development/python-modules/midea-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index 2c68a1278967..b0c57f4b1b03 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "midea-local";
-  version = "15.2.1";
+  version = "15.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "midea-lan";
     repo = "midea-local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rgryUG5uvmGw5j0fZY0dr+4jHLj2qDAbj8CkI+FA7OM=";
+    hash = "sha256-7ztyoImYJBpmt17IuljjsNa+hunM0rDcJC8ESZrSinE=";
   };
 
   postPatch = ''
