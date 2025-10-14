From: "onatustun" <git@onatustun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hyprmon: init at 0.0.12
Date: Tue, 14 Oct 2025 08:34:51 +0000
Message-ID: <451902.patch.cc6d1e3e1d48@nixpkgs.nixlore.dev>
In-Reply-To: <451902@nixpkgs.nixlore.dev>
References: <451902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451902/commits/cc6d1e3e1d488545256956792f768ff09b192989
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprmon/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hy/hyprmon/package.nix b/pkgs/by-name/hy/hyprmon/package.nix
index 71996ccea9fa..d2a7bbdacddb 100644
--- a/pkgs/by-name/hy/hyprmon/package.nix
+++ b/pkgs/by-name/hy/hyprmon/package.nix
@@ -17,12 +17,12 @@ buildGoModule rec {
 
   vendorHash = "sha256-THfdsr8jSvbcV1C2C2IJNvjeeonSZDfmCo6Ws2WreBA=";
 
-  meta = with lib; {
+  meta = {
     description = "TUI monitor configuration tool for Hyprland with visual layout, drag-and-drop, and profile management";
     homepage = "https://github.com/erans/hyprmon";
-    license = licenses.asl20;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ onatustun ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ onatustun ];
     mainProgram = "hyprmon";
   };
 }
