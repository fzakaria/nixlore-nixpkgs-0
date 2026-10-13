From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pycodestyle: 2.14.0 -> 2.15.0
Date: Tue, 13 Oct 2026 16:17:23 +0000
Message-ID: <573648.patch.aab687f491d5@nixpkgs.nixlore.dev>
In-Reply-To: <573648@nixpkgs.nixlore.dev>
References: <573648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573648/commits/aab687f491d52682dd7cdc9bde1a6ded39c9d565
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyCQA/pycodestyle/compare/2.14.0...2.15.0

Changelog: https://github.com/PyCQA/pycodestyle/blob/2.15.0/CHANGES.txt
---
 pkgs/development/python-modules/pycodestyle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycodestyle/default.nix b/pkgs/development/python-modules/pycodestyle/default.nix
index 90eed94b49e2..ac464bedb3e5 100644
--- a/pkgs/development/python-modules/pycodestyle/default.nix
+++ b/pkgs/development/python-modules/pycodestyle/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pycodestyle";
-  version = "2.14.0";
+  version = "2.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "pycodestyle";
     tag = version;
-    hash = "sha256-1EEQp/QEulrdU9tTe28NerQ33IWlAiSlicpmNYciW88=";
+    hash = "sha256-o/OddDPcCB/tc6qQ0OAJ5UpXaVh3zL2n8Z9BqPIrGdQ=";
   };
 
   build-system = [ setuptools ];
