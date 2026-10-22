From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.energyflip-api-client: remove disabled
Date: Thu, 22 Oct 2026 11:21:12 +0000
Message-ID: <577289.patch.a25498ccf7e7@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/a25498ccf7e7d0ee3b3d741fc7f25ae83e287554
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/energyflip-api-client/default.nix           | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/energyflip-api-client/default.nix b/pkgs/development/python-modules/energyflip-api-client/default.nix
index 8a1908e84723..509081b729d6 100644
--- a/pkgs/development/python-modules/energyflip-api-client/default.nix
+++ b/pkgs/development/python-modules/energyflip-api-client/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   aiohttp,
   yarl,
@@ -15,8 +14,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "DieEneSchrodinger";
     repo = "energyflip-client";
