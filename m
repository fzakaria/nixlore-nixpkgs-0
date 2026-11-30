From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vtherm-api: 0.10.0 -> 0.13.1
Date: Mon, 30 Nov 2026 15:26:51 +0000
Message-ID: <595617.patch.838af62c629e@nixpkgs.nixlore.dev>
In-Reply-To: <595617@nixpkgs.nixlore.dev>
References: <595617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595617/commits/838af62c629e90ebbb7127b7416ce9cb04ce3e26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vtherm-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vtherm-api/default.nix b/pkgs/development/python-modules/vtherm-api/default.nix
index c536786e97bb..b422bd446d5e 100644
--- a/pkgs/development/python-modules/vtherm-api/default.nix
+++ b/pkgs/development/python-modules/vtherm-api/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vtherm-api";
-  version = "0.10.0";
+  version = "0.13.1";
   pyproject = true;
 
   disabled = python.version != home-assistant.python3Packages.python.version;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jmcollin78";
     repo = "vtherm_api";
     tag = finalAttrs.version;
-    hash = "sha256-GWQILIHE8YbklwEhZz711RU4Y9GGla6z2ywJAkIyWlw=";
+    hash = "sha256-rhDEJayOT8b9KAzu3HFAf8irGFox4eSJ0QrgYur6o8c=";
   };
 
   nativeBuildInputs = [
