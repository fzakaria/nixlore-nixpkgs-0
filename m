From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacity{,_3}: remove wegank from maintainers
Date: Sun, 13 Sep 2026 18:54:25 +0000
Message-ID: <562981.patch.b1355dbdca2a@nixpkgs.nixlore.dev>
In-Reply-To: <562981@nixpkgs.nixlore.dev>
References: <562981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562981/commits/b1355dbdca2a2fcbedd9024fa88d4238cc3ed1c5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audacity/package.nix   | 1 -
 pkgs/by-name/au/audacity_3/package.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index 272a4e1a89f9..eaefd81c7c55 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -189,7 +189,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       johnrichardrinehart
       veprbl
-      wegank
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/au/audacity_3/package.nix b/pkgs/by-name/au/audacity_3/package.nix
index 753bb70f7ec6..2c8b9a79ce67 100644
--- a/pkgs/by-name/au/audacity_3/package.nix
+++ b/pkgs/by-name/au/audacity_3/package.nix
@@ -214,7 +214,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       veprbl
-      wegank
     ];
     platforms = lib.platforms.unix;
   };
