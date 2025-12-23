From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3.pkgs.pywlroots: Remove unneeded xorg libraries
Date: Tue, 23 Dec 2025 13:09:11 +0000
Message-ID: <473576.patch.cba0cdb2b4a1@nixpkgs.nixlore.dev>
In-Reply-To: <473576@nixpkgs.nixlore.dev>
References: <473576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473576/commits/cba0cdb2b4a1b262661709d997f9bf85a56150ad
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package builds without them and with them there aren't any references to
them in the `result/`.
---
 pkgs/development/python-modules/pywlroots/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
index ac99f9d6b957..fc6fe901a288 100644
--- a/pkgs/development/python-modules/pywlroots/default.nix
+++ b/pkgs/development/python-modules/pywlroots/default.nix
@@ -14,7 +14,6 @@
   wayland,
   pywayland,
   xkbcommon,
-  xorg,
   pytestCheckHook,
   qtile,
 }:
@@ -37,8 +36,6 @@ buildPythonPackage rec {
     libinput
     libxkbcommon
     pixman
-    xorg.libxcb
-    xorg.xcbutilwm
     udev
     wayland
     wlroots
