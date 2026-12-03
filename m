From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.pyswitchbot: 3.8.1 -> 3.8.4
Date: Thu, 03 Dec 2026 01:25:41 +0000
Message-ID: <596878.patch.ef523e6ef020@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/ef523e6ef020786ab23ec68ea847b4b2eb1140b7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sblibs/pySwitchbot/compare/3.8.1...3.8.4

Changelog: https://github.com/sblibs/pySwitchbot/releases/tag/3.8.4
---
 pkgs/development/python-modules/pyswitchbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyswitchbot/default.nix b/pkgs/development/python-modules/pyswitchbot/default.nix
index 756bf7074694..32e9c31f22f8 100644
--- a/pkgs/development/python-modules/pyswitchbot/default.nix
+++ b/pkgs/development/python-modules/pyswitchbot/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyswitchbot";
-  version = "3.8.1";
+  version = "3.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sblibs";
     repo = "pySwitchbot";
     tag = finalAttrs.version;
-    hash = "sha256-DjB7vYFwZNfvz0HQRiPBA7et1ohAflBvbDogL3ns8jA=";
+    hash = "sha256-llBshVYlIjp6zB1nxHyLOxyMjEOlThlVmo5tUpWg1HY=";
   };
 
   build-system = [ poetry-core ];
