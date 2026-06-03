From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyautogui: add changelog
Date: Wed, 03 Jun 2026 10:58:31 +0000
Message-ID: <527515.patch.7d000662732c@nixpkgs.nixlore.dev>
In-Reply-To: <527515@nixpkgs.nixlore.dev>
References: <527515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527515/commits/7d000662732c55d333017dcf8eedb1c1939a66c7
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyautogui/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
index 83d67257337d..57125a380d67 100644
--- a/pkgs/development/python-modules/pyautogui/default.nix
+++ b/pkgs/development/python-modules/pyautogui/default.nix
@@ -14,7 +14,7 @@
   xvfb-run,
   scrot,
 }:
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "pyautogui";
   version = "0.9.53";
   pyproject = true;
@@ -60,7 +60,8 @@ buildPythonPackage {
   meta = {
     description = "PyAutoGUI lets Python control the mouse and keyboard, and other GUI automation tasks";
     homepage = "https://github.com/asweigart/pyautogui";
+    changelog = "https://github.com/asweigart/pyautogui/blob/${finalAttrs.src.rev}/CHANGES.txt";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ lucasew ];
   };
-}
+})
