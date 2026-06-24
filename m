From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: 4.6 -> 4.7 as default
Date: Wed, 24 Jun 2026 20:39:51 +0000
Message-ID: <535065.patch.dbfac2ae598a@nixpkgs.nixlore.dev>
In-Reply-To: <535065@nixpkgs.nixlore.dev>
References: <535065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535065/commits/dbfac2ae598a1d1ee7a4c7b16c6b97eb0bb19e9b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index de9d6cf563ff..9dd49e8a1cc7 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -62,7 +62,7 @@ rec {
   godotPackages_4_5 = mkGodotPackages "4.5";
   godotPackages_4_6 = mkGodotPackages "4.6";
   godotPackages_4_7 = mkGodotPackages "4.7";
-  godotPackages_4 = godotPackages_4_6;
+  godotPackages_4 = godotPackages_4_7;
   godotPackages = godotPackages_4;
 
   godot_4_3 = godotPackages_4_3.godot;
