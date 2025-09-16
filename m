From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] godot: default to godot 4.5
Date: Tue, 16 Sep 2025 13:36:19 +0000
Message-ID: <443435.patch.fd5fbeb2cb46@nixpkgs.nixlore.dev>
In-Reply-To: <443435@nixpkgs.nixlore.dev>
References: <443435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443435/commits/fd5fbeb2cb468d504f5db8f2f04ea20aec248d70
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 0138dee4027f..81c965da73b9 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -60,7 +60,7 @@ rec {
   godotPackages_4_3 = mkGodotPackages "4.3";
   godotPackages_4_4 = mkGodotPackages "4.4";
   godotPackages_4_5 = mkGodotPackages "4.5";
-  godotPackages_4 = godotPackages_4_4;
+  godotPackages_4 = godotPackages_4_5;
   godotPackages = godotPackages_4;
 
   godot_4_3 = godotPackages_4_3.godot;
