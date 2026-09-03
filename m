From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] crosswords: Specify package categories
Date: Thu, 03 Sep 2026 21:03:17 +0000
Message-ID: <559645.patch.e5a300c918ca@nixpkgs.nixlore.dev>
In-Reply-To: <559645@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645/commits/e5a300c918ca07381f6e8fa44761b8ab5ccff56e
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosswords/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix
index 4e6e0b6fddda..14a7f639b887 100644
--- a/pkgs/by-name/cr/crosswords/package.nix
+++ b/pkgs/by-name/cr/crosswords/package.nix
@@ -68,5 +68,16 @@ stdenv.mkDerivation (finalAttrs: {
       l0b0
     ];
     platforms = lib.platforms.unix;
+    categories = with lib.categories; [
+      game.puzzle
+      implementedIn.c
+      interface.x11
+      role.program
+      scope.application
+      uitoolkit.gtk
+      use.editing
+      use.gameplaying
+      worksWith.file
+    ];
   };
 })
