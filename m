From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.intesis-gw-modbus: remove disabled
Date: Thu, 26 Nov 2026 19:35:36 +0000
Message-ID: <593783.patch.2b6a5088095b@nixpkgs.nixlore.dev>
In-Reply-To: <593783@nixpkgs.nixlore.dev>
References: <593783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593783/commits/2b6a5088095b1d18f04a510fa91056056a392d4b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed pythonOlder dependency and its usage.
---
 pkgs/development/python-modules/intesis-gw-modbus/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/intesis-gw-modbus/default.nix b/pkgs/development/python-modules/intesis-gw-modbus/default.nix
index 818bb0491291..a6b9167a5495 100644
--- a/pkgs/development/python-modules/intesis-gw-modbus/default.nix
+++ b/pkgs/development/python-modules/intesis-gw-modbus/default.nix
@@ -6,7 +6,6 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   setuptools-scm,
 }:
@@ -16,8 +15,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "TimoPtr";
     repo = "intesis-gw-modbus";
