From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] python3Packages.homelink-integration-api: 0.0.1 -> 0.0.5
Date: Fri, 05 Jun 2026 21:16:14 +0000
Message-ID: <528587.patch.210c23f00b93@nixpkgs.nixlore.dev>
In-Reply-To: <528587@nixpkgs.nixlore.dev>
References: <528587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528587/commits/210c23f00b93681c6cdba7c3d25d3ed9a7ae584d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Gentex-Corporation/homelink-integration-api/compare/v0.0.1...v0.0.5

Changelog: https://github.com/Gentex-Corporation/homelink-integration-api/releases/tag/v0.0.5
---
 .../python-modules/homelink-integration-api/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/homelink-integration-api/default.nix b/pkgs/development/python-modules/homelink-integration-api/default.nix
index d04373fa3181..7520626d967f 100644
--- a/pkgs/development/python-modules/homelink-integration-api/default.nix
+++ b/pkgs/development/python-modules/homelink-integration-api/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "homelink-integration-api";
-  version = "0.0.1";
+  version = "0.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Gentex-Corporation";
     repo = "homelink-integration-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ELEqx41JSAmXBEowwJ1tYPZV40hMjswaHQonD+1IG5E=";
+    hash = "sha256-N46c7SgEUQUs2UlNVjcCLpNBpUNI4WPDydl3gB+jmag=";
   };
 
   build-system = [ setuptools ];
