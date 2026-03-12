From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] fcitx5-black-simplicity: modernize
Date: Thu, 12 Mar 2026 13:20:27 +0000
Message-ID: <499258.patch.16432a62a6e6@nixpkgs.nixlore.dev>
In-Reply-To: <499258@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258/commits/16432a62a6e65fdb539e41202ea7140096498816
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-black-simplicity/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-black-simplicity/package.nix b/pkgs/by-name/fc/fcitx5-black-simplicity/package.nix
index 7aaf641ee0dc..e5a3b42a9e60 100644
--- a/pkgs/by-name/fc/fcitx5-black-simplicity/package.nix
+++ b/pkgs/by-name/fc/fcitx5-black-simplicity/package.nix
@@ -29,11 +29,11 @@ stdenvNoCC.mkDerivation {
 
   passthru.updateScript = unstableGitUpdater { };
 
-  meta = with lib; {
+  meta = {
     description = "Monochrome skin that gives a simpler look to fcitx5";
     homepage = "https://github.com/fuzakebito/fcitx5-Black-Simplicity";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ alexandrutocar ];
-    platforms = platforms.all;
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ alexandrutocar ];
+    platforms = lib.platforms.all;
   };
 }
