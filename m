From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] adwsteamgtk: add maintainer iedame
Date: Fri, 26 Sep 2025 00:10:56 +0000
Message-ID: <446194.patch.63154175e9c7@nixpkgs.nixlore.dev>
In-Reply-To: <446194@nixpkgs.nixlore.dev>
References: <446194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446194/commits/63154175e9c75acef57ca4413ff96bf62639bf13
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e687fc583ad9f70f6cb55d50748c7c95feadddb)
---
 pkgs/by-name/ad/adwsteamgtk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adwsteamgtk/package.nix b/pkgs/by-name/ad/adwsteamgtk/package.nix
index 6d8f07f8ac08..ea511de07ff4 100644
--- a/pkgs/by-name/ad/adwsteamgtk/package.nix
+++ b/pkgs/by-name/ad/adwsteamgtk/package.nix
@@ -46,7 +46,10 @@ python3Packages.buildPythonApplication rec {
     description = "Simple Gtk wrapper for Adwaita-for-Steam";
     homepage = "https://github.com/Foldex/AdwSteamGtk";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.reedrw ];
+    maintainers = with lib.maintainers; [
+      reedrw
+      iedame
+    ];
     mainProgram = "adwaita-steam-gtk";
     platforms = lib.platforms.linux;
   };
