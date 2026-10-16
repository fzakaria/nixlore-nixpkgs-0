From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/37] python3Packages.py-opendisplay: 7.17.1 -> 7.18.1
Date: Fri, 16 Oct 2026 21:01:52 +0000
Message-ID: <574983.patch.e361ac61c4a5@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/e361ac61c4a547d157b12250168edba76a3b3767
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OpenDisplay/py-opendisplay/compare/v7.17.1...v7.18.1

Changelog: https://github.com/OpenDisplay/py-opendisplay/releases/tag/v7.18.1
---
 pkgs/development/python-modules/py-opendisplay/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-opendisplay/default.nix b/pkgs/development/python-modules/py-opendisplay/default.nix
index 02323fb5997b..592c0ff10167 100644
--- a/pkgs/development/python-modules/py-opendisplay/default.nix
+++ b/pkgs/development/python-modules/py-opendisplay/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-opendisplay";
-  version = "7.17.1";
+  version = "7.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenDisplay";
     repo = "py-opendisplay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V6KtUPN7WGnSduEmNW6mM1YBtkOH9SF64fTMpGwDd6U=";
+    hash = "sha256-qNhOb+3tAsX/ED7YO5SC9N7sMpVWkcKa1sBT+bvtW9w=";
   };
 
   build-system = [ hatchling ];
