From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] daggerfall-unity: Specify package categories
Date: Thu, 03 Sep 2026 21:03:18 +0000
Message-ID: <559645.patch.3599829a53ac@nixpkgs.nixlore.dev>
In-Reply-To: <559645@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645/commits/3599829a53ac9447b79c0d6aa7c0efcd28002219
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daggerfall-unity/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index 2a94cbc6b451..efadc7c9a187 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -122,5 +122,13 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ l0b0 ];
     platforms = [ "x86_64-linux" ];
+    categories = with lib.categories; [
+      game.rpg
+      implementedIn.cSharp
+      interface._3d
+      role.program
+      scope.application
+      use.gameplaying
+    ];
   };
 })
