From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nest-asyncio2: 1.7.2 -> 1.7.4
Date: Sun, 11 Oct 2026 15:37:09 +0000
Message-ID: <572858.patch.53bff29fdb0c@nixpkgs.nixlore.dev>
In-Reply-To: <572858@nixpkgs.nixlore.dev>
References: <572858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572858/commits/53bff29fdb0cb5a20450ff94959bad2f01cff540
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Chaoses-Ib/nest-asyncio2/releases/tag/v1.7.4
---
 pkgs/development/python-modules/nest-asyncio2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nest-asyncio2/default.nix b/pkgs/development/python-modules/nest-asyncio2/default.nix
index f71ceef035da..9af46ba5b5cf 100644
--- a/pkgs/development/python-modules/nest-asyncio2/default.nix
+++ b/pkgs/development/python-modules/nest-asyncio2/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nest-asyncio2";
-  version = "1.7.2";
+  version = "1.7.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Chaoses-Ib";
     repo = "nest-asyncio2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T7jUa4odhJZ1lpJjVmPrqur8ro2Iqccwf4khEb4ArGs=";
+    hash = "sha256-qNetaOdR4icUXWncat4vITwnjmx5MhAgUz0t61Bvztc=";
   };
 
   build-system = [
