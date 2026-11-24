From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionshare: 2.7.2 -> 2.7.3
Date: Tue, 24 Nov 2026 23:01:39 +0000
Message-ID: <592727.patch.7230eeca49fe@nixpkgs.nixlore.dev>
In-Reply-To: <592727@nixpkgs.nixlore.dev>
References: <592727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592727/commits/7230eeca49fe9154f02719aa2730c67da52f74c7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/onionshare/onionshare/compare/v2.7.2...v2.7.3

Changelog: https://github.com/onionshare/onionshare/releases/tag/v2.7.3
---
 pkgs/by-name/on/onionshare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onionshare/package.nix b/pkgs/by-name/on/onionshare/package.nix
index d8b788de1932..3db4759706fd 100644
--- a/pkgs/by-name/on/onionshare/package.nix
+++ b/pkgs/by-name/on/onionshare/package.nix
@@ -19,14 +19,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "onionshare-cli";
-  version = "2.7.2";
+  version = "2.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onionshare";
     repo = "onionshare";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QgNgVsMuJtRV5d5bzEivNH4RDMQuwu36/BqSSu+7dG0=";
+    hash = "sha256-bWW2O4u/gwvNMiXBzOXWYLD7h9Z89QABW8JJeVc8Bxw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cli";
