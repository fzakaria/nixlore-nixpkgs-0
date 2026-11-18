From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.switchbot-api: 2.13.1 -> 2.14.0
Date: Wed, 18 Nov 2026 09:35:05 +0000
Message-ID: <589848.patch.5d519a67d01a@nixpkgs.nixlore.dev>
In-Reply-To: <589848@nixpkgs.nixlore.dev>
References: <589848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589848/commits/5d519a67d01a01891d8a338338d5187bb77e2d86
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SeraphicCorp/py-switchbot-api/compare/v2.13.1...v2.14.0

Changelog: https://github.com/SeraphicCorp/py-switchbot-api/releases/tag/v2.14.0
---
 pkgs/development/python-modules/switchbot-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/switchbot-api/default.nix b/pkgs/development/python-modules/switchbot-api/default.nix
index 1e1d66b3caaf..1b0ea8eef55b 100644
--- a/pkgs/development/python-modules/switchbot-api/default.nix
+++ b/pkgs/development/python-modules/switchbot-api/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "switchbot-api";
-  version = "2.13.1";
+  version = "2.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SeraphicCorp";
     repo = "py-switchbot-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-45sWBVzHXDxyAGCLesh34wBEbwUri6J57UKiMWx/67M=";
+    hash = "sha256-0RNGDe733cxKRjY3DhfHyIEVmXJ2KRd0EJH4+0GJhao=";
   };
 
   build-system = [ poetry-core ];
