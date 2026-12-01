From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deebot-client: 18.7.0 -> 18.8.0
Date: Tue, 01 Dec 2026 21:03:55 +0000
Message-ID: <596279.patch.1d2604628656@nixpkgs.nixlore.dev>
In-Reply-To: <596279@nixpkgs.nixlore.dev>
References: <596279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596279/commits/1d2604628656b2e73e1d424d6fc95413c063a476
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deebot-client/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/deebot-client/default.nix b/pkgs/development/python-modules/deebot-client/default.nix
index 9d52dcfa548a..de2b88d97f5c 100644
--- a/pkgs/development/python-modules/deebot-client/default.nix
+++ b/pkgs/development/python-modules/deebot-client/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "deebot-client";
-  version = "18.7.0";
+  version = "18.8.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -34,12 +34,12 @@ buildPythonPackage (finalAttrs: {
     owner = "DeebotUniverse";
     repo = "client.py";
     tag = finalAttrs.version;
-    hash = "sha256-Eqq/4YruOxtgIeoHX0XedUCk1gf+KLN1uEhgAsGzSQk=";
+    hash = "sha256-3EmWDhOoyIlGbhvnI5FrdiAVpZKvqZhNuzOvxkuIyXk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-zbwQgI+fXn2xVwbunt5cq5vykBgE0cUR/7tpBPyfJ/I=";
+    hash = "sha256-xUsZH2yUuwDjf1oyT6XA/qM3n309+Y1ujDbwx/aQ7lE=";
   };
 
   nativeBuildInputs = [
