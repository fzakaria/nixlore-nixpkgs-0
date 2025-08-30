From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adb-homeassistant: 1.3.1 -> 1.3.0
Date: Sat, 30 Aug 2025 07:49:34 +0000
Message-ID: <438542.patch.06a76d430fe8@nixpkgs.nixlore.dev>
In-Reply-To: <438542@nixpkgs.nixlore.dev>
References: <438542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438542/commits/06a76d430fe86604ac059615af71c13e44e228b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adb-homeassistant/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/adb-homeassistant/default.nix b/pkgs/development/python-modules/adb-homeassistant/default.nix
index a5f539d95029..dfbbedd7183d 100644
--- a/pkgs/development/python-modules/adb-homeassistant/default.nix
+++ b/pkgs/development/python-modules/adb-homeassistant/default.nix
@@ -10,7 +10,7 @@
 }:
 buildPythonPackage {
   pname = "adb-homeassistant";
-  version = "1.3.1";
+  version = "1.3.0";
   format = "setuptools";
 
   # pypi does not contain tests, using github sources instead
