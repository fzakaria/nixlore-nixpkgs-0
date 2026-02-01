From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpiodevice: 0.0.4 -> 0.0.5
Date: Sun, 01 Feb 2026 12:54:47 +0000
Message-ID: <485925.patch.90c6cd41e6d8@nixpkgs.nixlore.dev>
In-Reply-To: <485925@nixpkgs.nixlore.dev>
References: <485925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485925/commits/90c6cd41e6d8b11e2aa5abcad3aefd35ee6b8110
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpiodevice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gpiodevice/default.nix b/pkgs/development/python-modules/gpiodevice/default.nix
index 8f29837fb3e8..0cba569db157 100644
--- a/pkgs/development/python-modules/gpiodevice/default.nix
+++ b/pkgs/development/python-modules/gpiodevice/default.nix
@@ -11,14 +11,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "gpiodevice";
-  version = "0.0.4";
+  version = "0.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pimoroni";
     repo = "gpiodevice-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1vZHRCHUmG+t0TYxYzc2qwElKrcLa0WmQ+FI5GTN1A8=";
+    hash = "sha256-alff1qWxxcG6ooSQdAZ/T+ALYvWC41vX0mMu/xBeGb4=";
   };
 
   build-system = [
