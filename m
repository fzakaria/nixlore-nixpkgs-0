From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jupyterlite: 0.8.5 -> 0.8.7
Date: Fri, 17 Jul 2026 01:36:35 +0000
Message-ID: <542772.patch.78c1a1eb22a7@nixpkgs.nixlore.dev>
In-Reply-To: <542772@nixpkgs.nixlore.dev>
References: <542772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542772/commits/78c1a1eb22a7d5395ff4908352c0847519d5969b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyterlite/jupyterlite/compare/v0.8.5...v0.8.7

Changelog: https://github.com/jupyterlite/jupyterlite/blob/refs/tags/v0.8.7/CHANGELOG.md
---
 pkgs/development/python-modules/jupyterlite-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlite-core/default.nix b/pkgs/development/python-modules/jupyterlite-core/default.nix
index a1825c0e6e36..8a956f5ba8d2 100644
--- a/pkgs/development/python-modules/jupyterlite-core/default.nix
+++ b/pkgs/development/python-modules/jupyterlite-core/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyterlite-core";
-  version = "0.8.5";
+  version = "0.8.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyterlite";
     repo = "jupyterlite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7T5Kwy4A9h4F+yl2BkmdsOCmKBqmBbZ4/gZXfTKqTrU=";
+    hash = "sha256-NhEASYiPdu/lkBUCiH4nVI6iEBb9v3Djs/9N+BovfgA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/py/jupyterlite-core";
