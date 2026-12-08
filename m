From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] python3Packages.infrared-protocols: 10.8.0 -> 10.9.0
Date: Tue, 08 Dec 2026 00:27:03 +0000
Message-ID: <599026.patch.642e6ee0d2f2@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/642e6ee0d2f2e660e72baf2484e02747a3910ae5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/infrared-protocols/compare/10.8.0...10.9.0

Changelog: https://github.com/home-assistant-libs/infrared-protocols/releases/tag/10.9.0
---
 .../development/python-modules/infrared-protocols/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/infrared-protocols/default.nix b/pkgs/development/python-modules/infrared-protocols/default.nix
index d8d4fab4aa74..cccc803ad4d2 100644
--- a/pkgs/development/python-modules/infrared-protocols/default.nix
+++ b/pkgs/development/python-modules/infrared-protocols/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "infrared-protocols";
-  version = "10.8.0";
+  version = "10.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "infrared-protocols";
     tag = finalAttrs.version;
-    hash = "sha256-K8g4FTAmzkEn5DRRIgN7GprbQ/Y48gYvhEDCi2KftO4=";
+    hash = "sha256-mNHzcPgAjgeG3kMkCjM+0T+wLPy/XQbisfjXsZA80ig=";
   };
 
   postPatch = ''
