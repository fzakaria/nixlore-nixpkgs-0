From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {nixos/,}dawarich: add tmarkus to maintainers
Date: Fri, 20 Mar 2026 23:08:24 +0000
Message-ID: <501785.patch.84a079943be4@nixpkgs.nixlore.dev>
In-Reply-To: <501785@nixpkgs.nixlore.dev>
References: <501785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501785/commits/84a079943be4b1b0214b46acc02c843ce2a84e23
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 462e4679cb8578f070f933f2a1fa99222d55bba3)
---
 nixos/modules/services/web-apps/dawarich.nix | 1 +
 pkgs/by-name/da/dawarich/package.nix         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
index 9d2d83242fc1..aa6d82eb83f1 100644
--- a/nixos/modules/services/web-apps/dawarich.nix
+++ b/nixos/modules/services/web-apps/dawarich.nix
@@ -701,6 +701,7 @@ in
 
   meta.maintainers = with lib.maintainers; [
     diogotcorreia
+    tmarkus
   ];
 
 }
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index 81154d401d6d..69ce9f830989 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -136,6 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       diogotcorreia
+      tmarkus
     ];
     platforms = lib.platforms.linux;
   };
