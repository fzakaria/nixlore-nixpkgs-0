From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/33] python3Packages.pyobjus: remove myself from maintainership
Date: Thu, 03 Dec 2026 22:08:59 +0000
Message-ID: <597230.patch.89889a64a95e@nixpkgs.nixlore.dev>
In-Reply-To: <597230@nixpkgs.nixlore.dev>
References: <597230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597230/commits/89889a64a95eef9fb7336794f43dc424d65b3c8d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
