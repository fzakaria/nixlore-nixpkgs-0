From: "ulic-youthlic" <ulic.youthlic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fcitx5-rose-pine: add `ulic-youthlic` to maintainer list
Date: Thu, 22 Oct 2026 13:19:09 +0000
Message-ID: <577368.patch.0ae0afcf7538@nixpkgs.nixlore.dev>
In-Reply-To: <577368@nixpkgs.nixlore.dev>
References: <577368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577368/commits/0ae0afcf753830c53b8d620943a7ffdfe4b9f08d
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-rose-pine/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
index eede613baa7b..59a144858276 100644
--- a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
+++ b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
@@ -27,7 +27,10 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Fcitx5 themes based on Rosé Pine";
     homepage = "https://github.com/rose-pine/fcitx5";
-    maintainers = with lib.maintainers; [ rosehobgoblin ];
+    maintainers = with lib.maintainers; [
+      rosehobgoblin
+      ulic-youthlic
+    ];
     platforms = lib.platforms.all;
     license = lib.licenses.unfree;
   };
