From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] cinnamon-gsettings-overrides: Drop bulky
Date: Sat, 14 Nov 2026 08:37:45 +0000
Message-ID: <588021.patch.f15421c2ad9f@nixpkgs.nixlore.dev>
In-Reply-To: <588021@nixpkgs.nixlore.dev>
References: <588021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588021/commits/f15421c2ad9f90f04bac7ece6495da3f0c1df28a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not look like mint-artwork is overriding it anymore.
---
 pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
index ecbe130d8f5f..e13359fbbd93 100644
--- a/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
+++ b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
@@ -16,7 +16,6 @@
   cinnamon-session,
   cinnamon-settings-daemon,
   cinnamon,
-  bulky,
 }:
 
 let
@@ -28,7 +27,6 @@ let
     mint-artwork
 
     # on
-    bulky
     muffin
     nemo
     xapp
