From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.volvocarsapi: remove disabled
Date: Mon, 09 Nov 2026 03:13:34 +0000
Message-ID: <585242.patch.316377b72e34@nixpkgs.nixlore.dev>
In-Reply-To: <585242@nixpkgs.nixlore.dev>
References: <585242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585242/commits/316377b72e341c25d235326e0133e02d1939bb09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the restriction for Python version older than 3.12.
---
 pkgs/development/python-modules/volvocarsapi/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/volvocarsapi/default.nix b/pkgs/development/python-modules/volvocarsapi/default.nix
index e02b232a27e3..df56876f2603 100644
--- a/pkgs/development/python-modules/volvocarsapi/default.nix
+++ b/pkgs/development/python-modules/volvocarsapi/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pyprojectVersionPatchHook,
-  pythonOlder,
   aiohttp,
   yarl,
   hatchling,
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "0.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "thomasddn";
     repo = "volvo-cars-api";
