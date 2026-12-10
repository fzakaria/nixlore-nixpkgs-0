From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/33] python3Packages.pyobjus: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:59 +0000
Message-ID: <600188.patch.bbb2d5cdc8d2@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/bbb2d5cdc8d2e75319d90a8788bb5ac304a7bdfa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89889a64a95eef9fb7336794f43dc424d65b3c8d)
---
 pkgs/development/python-modules/pyobjus/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyobjus/default.nix b/pkgs/development/python-modules/pyobjus/default.nix
index ddbb31f8ba5a..76b9f4e1d261 100644
--- a/pkgs/development/python-modules/pyobjus/default.nix
+++ b/pkgs/development/python-modules/pyobjus/default.nix
@@ -63,9 +63,7 @@ buildPythonPackage (finalAttrs: {
     description = "Access Objective-C classes from Python";
     homepage = "https://github.com/kivy/pyobjus";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      drupol
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.darwin;
   };
 })
