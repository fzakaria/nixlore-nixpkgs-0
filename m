From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.questionary: 2.1.0 -> 2.1.1
Date: Sun, 31 Aug 2025 03:16:02 +0000
Message-ID: <438787.patch.da46d214807b@nixpkgs.nixlore.dev>
In-Reply-To: <438787@nixpkgs.nixlore.dev>
References: <438787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438787/commits/da46d214807b84736a50ff23d77ded06ded0db7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/questionary/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/questionary/default.nix b/pkgs/development/python-modules/questionary/default.nix
index 52aab0d5004e..b13a4b1b7289 100644
--- a/pkgs/development/python-modules/questionary/default.nix
+++ b/pkgs/development/python-modules/questionary/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "questionary";
-  version = "2.1.0";
+  version = "2.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "tmbo";
     repo = "questionary";
     tag = version;
-    hash = "sha256-HiQsOkG3oK+hnyeFjebnVASxpZhUPGBGz69JvPO43fM=";
+    hash = "sha256-r7F5y6KD6zonQGtO/9OuCTMTWdkCdd9aqTgKg6eWp08=";
   };
 
   pythonRelaxDeps = [ "prompt_toolkit" ];
