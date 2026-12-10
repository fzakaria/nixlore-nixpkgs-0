From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vtherm-api: 0.13.1 -> 0.14.1
Date: Thu, 10 Dec 2026 17:01:23 +0000
Message-ID: <600423.patch.0de845b87d63@nixpkgs.nixlore.dev>
In-Reply-To: <600423@nixpkgs.nixlore.dev>
References: <600423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600423/commits/0de845b87d635914c5197e930f0951a06055fa93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vtherm-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vtherm-api/default.nix b/pkgs/development/python-modules/vtherm-api/default.nix
index b422bd446d5e..6295b86858c8 100644
--- a/pkgs/development/python-modules/vtherm-api/default.nix
+++ b/pkgs/development/python-modules/vtherm-api/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vtherm-api";
-  version = "0.13.1";
+  version = "0.14.1";
   pyproject = true;
 
   disabled = python.version != home-assistant.python3Packages.python.version;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jmcollin78";
     repo = "vtherm_api";
     tag = finalAttrs.version;
-    hash = "sha256-rhDEJayOT8b9KAzu3HFAf8irGFox4eSJ0QrgYur6o8c=";
+    hash = "sha256-aes3Zzra42A1SdWAaryoVn4P3DqtdTOscXdvsEgLfvI=";
   };
 
   nativeBuildInputs = [
