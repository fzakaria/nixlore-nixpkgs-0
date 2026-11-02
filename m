From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python3Packages.pypdf: 6.21.1 -> 6.21.2
Date: Mon, 02 Nov 2026 23:53:28 +0000
Message-ID: <582473.patch.ac0130ca1520@nixpkgs.nixlore.dev>
In-Reply-To: <582473@nixpkgs.nixlore.dev>
References: <582473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582473/commits/ac0130ca1520db5fb4c83d229df0f2a79397e5bb
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/6.21.1...6.21.2

Changelog: https://github.com/py-pdf/pypdf/blob/6.21.2/CHANGELOG.md
(cherry picked from commit 1ee0e36335da89546e3b5074df82f8f7958219ed)
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 473f362e09c3..0395c09927cd 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "6.21.1";
+  version = "6.21.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-NMt59slIF74Ml+j1TTXAXMQ3RNsAGb2HSK6mZNadTew=";
+    hash = "sha256-fbalE7me0sLhwDnl8iM7w/ghVBKuyj8L/fp5TP99w4g=";
   };
 
   outputs = [
