From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyhomee: 1.4.6 -> 1.4.7
Date: Tue, 27 Oct 2026 18:10:57 +0000
Message-ID: <579740.patch.56708a6fc462@nixpkgs.nixlore.dev>
In-Reply-To: <579740@nixpkgs.nixlore.dev>
References: <579740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579740/commits/56708a6fc462ad9ad967385a69cd190a82876628
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Taraman17/pyHomee/compare/v1.4.6...v1.4.7

Changelog: https://github.com/Taraman17/pyHomee/releases/tag/v1.4.7
---
 pkgs/development/python-modules/pyhomee/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhomee/default.nix b/pkgs/development/python-modules/pyhomee/default.nix
index 2e74a7c5283c..cca880cadc87 100644
--- a/pkgs/development/python-modules/pyhomee/default.nix
+++ b/pkgs/development/python-modules/pyhomee/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyhomee";
-  version = "1.4.6";
+  version = "1.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Taraman17";
     repo = "pyHomee";
     tag = "v${version}";
-    hash = "sha256-Z23LIVFl1LQ1zZ1oOsJztpM+UTPWyG2+tGU8TxacihM=";
+    hash = "sha256-/qLs/ZmGc0N3Fs78Jbd0SbeMMf/gzMrXmrbeBFc7O6k=";
   };
 
   build-system = [ setuptools ];
