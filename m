From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.pypdf: 6.21.0 -> 6.21.1
Date: Mon, 02 Nov 2026 23:53:27 +0000
Message-ID: <582473.patch.6969a1e7783e@nixpkgs.nixlore.dev>
In-Reply-To: <582473@nixpkgs.nixlore.dev>
References: <582473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582473/commits/6969a1e7783eaa080a3eea0f3d2008aa478e8298
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/6.21.0...6.21.1

Changelog: https://github.com/py-pdf/pypdf/blob/6.21.1/CHANGELOG.md
(cherry picked from commit e5f9f6ff8e600593d82ff05dda1318ff17eb7716)
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 0c59684d70f9..473f362e09c3 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "6.21.0";
+  version = "6.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-URcrPWp0bIaD2XwijMuxXPPky8TI7drC8BMe5Gg5k6Q=";
+    hash = "sha256-NMt59slIF74Ml+j1TTXAXMQ3RNsAGb2HSK6mZNadTew=";
   };
 
   outputs = [
