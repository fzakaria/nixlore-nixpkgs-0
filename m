From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionshare: 2.7.1 -> 2.7.2
Date: Fri, 13 Nov 2026 22:50:06 +0000
Message-ID: <587874.patch.b28fdd0d5766@nixpkgs.nixlore.dev>
In-Reply-To: <587874@nixpkgs.nixlore.dev>
References: <587874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587874/commits/b28fdd0d5766ebe67850fe249614403f6ae3352a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/onionshare/onionshare/compare/v2.7.1...v2.7.2

Changelog: https://github.com/onionshare/onionshare/releases/tag/v2.7.2
---
 pkgs/by-name/on/onionshare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onionshare/package.nix b/pkgs/by-name/on/onionshare/package.nix
index af164b090ab3..d8b788de1932 100644
--- a/pkgs/by-name/on/onionshare/package.nix
+++ b/pkgs/by-name/on/onionshare/package.nix
@@ -19,14 +19,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "onionshare-cli";
-  version = "2.7.1";
+  version = "2.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onionshare";
     repo = "onionshare";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TCPn6oTRITMuqB2qMTChIKSm+vm7nPn0NleFK97vLko=";
+    hash = "sha256-QgNgVsMuJtRV5d5bzEivNH4RDMQuwu36/BqSSu+7dG0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cli";
