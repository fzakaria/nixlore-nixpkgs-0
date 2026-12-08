From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] python3Packages.doorbirdpy: 3.0.13 -> 3.1.0
Date: Tue, 08 Dec 2026 00:27:02 +0000
Message-ID: <599026.patch.d666d8a7eda1@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/d666d8a7eda1fc90350836ba825f7b4a58c379a9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/klikini/doorbirdpy/-/compare/3.0.13...3.1.0

Changelog: https://gitlab.com/klikini/doorbirdpy/-/tags/3.1.0
---
 pkgs/development/python-modules/doorbirdpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/doorbirdpy/default.nix b/pkgs/development/python-modules/doorbirdpy/default.nix
index 84d786887c93..96954cccd55b 100644
--- a/pkgs/development/python-modules/doorbirdpy/default.nix
+++ b/pkgs/development/python-modules/doorbirdpy/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "doorbirdpy";
-  version = "3.0.13";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "klikini";
     repo = "doorbirdpy";
     tag = version;
-    hash = "sha256-0YTI1t8n7zHXV8EQFCNt39MkD2mg2SkrcIXbRKoq/3k=";
+    hash = "sha256-oziEFoq9gjIyIwfti01cBSmR5rQKxXdlalGLP5uDEDE=";
   };
 
   build-system = [ setuptools ];
