From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyoverkiz: remove disabled
Date: Thu, 01 Jan 2026 21:01:39 +0000
Message-ID: <476026.patch.3d7e3988fe83@nixpkgs.nixlore.dev>
In-Reply-To: <476026@nixpkgs.nixlore.dev>
References: <476026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476026/commits/3d7e3988fe838bd6b5db562e2dea39cbe5f01f5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove pythonOlder dependency and its usage.
---
 pkgs/development/python-modules/pyoverkiz/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyoverkiz/default.nix b/pkgs/development/python-modules/pyoverkiz/default.nix
index aeec3675ba6c..fff97993a3e4 100644
--- a/pkgs/development/python-modules/pyoverkiz/default.nix
+++ b/pkgs/development/python-modules/pyoverkiz/default.nix
@@ -10,7 +10,6 @@
   pyhumps,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   warrant-lite,
 }:
 
@@ -19,8 +18,6 @@ buildPythonPackage rec {
   version = "1.19.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "iMicknl";
     repo = "python-overkiz-api";
