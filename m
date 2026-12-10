From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/33] python3Packages.lxst: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:53 +0000
Message-ID: <600188.patch.037a7131729a@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/037a7131729a2f94f70d25a393da41624893767d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f29f23c4c12fb69ccc731e0bcaa5f87444f8c75d)
---
 pkgs/development/python-modules/lxst/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lxst/default.nix b/pkgs/development/python-modules/lxst/default.nix
index 847fea6d2509..85da92de3f03 100644
--- a/pkgs/development/python-modules/lxst/default.nix
+++ b/pkgs/development/python-modules/lxst/default.nix
@@ -52,9 +52,7 @@ buildPythonPackage (finalAttrs: {
     description = "Simple and flexible real-time streaming format and delivery protocol for Reticulum";
     homepage = "https://github.com/markqvist/LXST";
     license = lib.licenses.reticulum;
-    maintainers = with lib.maintainers; [
-      drupol
-    ];
+    maintainers = [ ];
     mainProgram = "rnphone";
   };
 })
