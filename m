From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.e3dc-ess-modbus: remove disabled
Date: Thu, 26 Nov 2026 19:24:21 +0000
Message-ID: <593777.patch.9fd1377eb372@nixpkgs.nixlore.dev>
In-Reply-To: <593777@nixpkgs.nixlore.dev>
References: <593777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593777/commits/9fd1377eb3729e05a157c0749553a1f7a3e3db85
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the pythonOlder restriction for version 3.12.
---
 pkgs/development/python-modules/e3dc-ess-modbus/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/e3dc-ess-modbus/default.nix b/pkgs/development/python-modules/e3dc-ess-modbus/default.nix
index 58c06ed36459..f549e7a16ddf 100644
--- a/pkgs/development/python-modules/e3dc-ess-modbus/default.nix
+++ b/pkgs/development/python-modules/e3dc-ess-modbus/default.nix
@@ -7,7 +7,6 @@
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -15,8 +14,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "AlCalzone";
     repo = "e3dc-ess-modbus";
