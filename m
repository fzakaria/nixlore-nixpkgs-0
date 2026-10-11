From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.energyflip-api-client: remove disabled
Date: Sun, 11 Oct 2026 22:47:57 +0000
Message-ID: <572998.patch.a25498ccf7e7@nixpkgs.nixlore.dev>
In-Reply-To: <572998@nixpkgs.nixlore.dev>
References: <572998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572998/commits/a25498ccf7e7d0ee3b3d741fc7f25ae83e287554
X-GitHub-Login: JamieMagee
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
