From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.chefiq-ble: 1.0.1 -> 1.1.1
Date: Fri, 06 Nov 2026 01:24:39 +0000
Message-ID: <583840.patch.da084ff83c19@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/da084ff83c193986a39b8579524aa789f68985ee
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Invader444/chefiq-ble/compare/v1.0.1...v1.1.1

Changelog: https://github.com/Invader444/chefiq-ble/releases/tag/v1.1.1
---
 pkgs/development/python-modules/chefiq-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chefiq-ble/default.nix b/pkgs/development/python-modules/chefiq-ble/default.nix
index cd4b44ff58a6..cef5b54bb54d 100644
--- a/pkgs/development/python-modules/chefiq-ble/default.nix
+++ b/pkgs/development/python-modules/chefiq-ble/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "chefiq-ble";
-  version = "1.0.1";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Invader444";
     repo = "chefiq-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aC0v3KtZEnEz90kJPxx0euUM/h6NzLnvI9WggImYQ5c=";
+    hash = "sha256-4zxEUtcsi91lgRU6WFnPMaGR5hjUWHXZyInP3MIoqEo=";
   };
 
   build-system = [ hatchling ];
