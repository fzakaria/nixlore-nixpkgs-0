From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/33] sideband: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:45 +0000
Message-ID: <600188.patch.d11d88c9f0d4@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/d11d88c9f0d46ef7c06da644a42464609381d554
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6556170955d1a417551dfd3321d05d8156bc140)
---
 pkgs/by-name/si/sideband/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sideband/package.nix b/pkgs/by-name/si/sideband/package.nix
index 66d3176947f9..dadb15e1f4d5 100644
--- a/pkgs/by-name/si/sideband/package.nix
+++ b/pkgs/by-name/si/sideband/package.nix
@@ -74,9 +74,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
     description = "LXMF client allowing you to communicate with people or LXMF-compatible systems over Reticulum networks";
     homepage = "https://github.com/markqvist/Sideband";
     license = lib.licenses.cc-by-nc-sa-40;
-    maintainers = with lib.maintainers; [
-      drupol
-    ];
+    maintainers = [ ];
     mainProgram = "sideband";
   };
 })
