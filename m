From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/33] python3Packages.lxmf: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:52 +0000
Message-ID: <600188.patch.8bdb9304c910@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/8bdb9304c9108766d48ad06d257b5ecc19e4ad57
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b7721eacca098fcd390bfd8938c37f18c293e58a)
---
 pkgs/development/python-modules/lxmf/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index ef3f2226900f..3702a87cba94 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -45,10 +45,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/markqvist/lxmf";
     changelog = "https://github.com/markqvist/LXMF/releases/tag/${finalAttrs.version}";
     license = lib.licenses.reticulum;
-    maintainers = with lib.maintainers; [
-      drupol
-      fab
-    ];
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "lxmd";
   };
 })
