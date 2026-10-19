From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] joplin-desktop: change desktop item to match upstream, fix icons
Date: Mon, 19 Oct 2026 19:33:28 +0000
Message-ID: <576082.patch.739b190c3bb2@nixpkgs.nixlore.dev>
In-Reply-To: <576082@nixpkgs.nixlore.dev>
References: <576082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576082/commits/739b190c3bb29847db52a744df491eadf0a60a23
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Panzhunter <76540501+Panzhunter@users.noreply.github.com>
(cherry picked from commit 2b560e764a1e0f716a80c1ec078e82beae74fc63)
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 86c3c59344d5..2cffd4c71970 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -228,13 +228,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   desktopItems = [
     (makeDesktopItem {
-      name = "joplin";
+      name = "appimagekit-joplin";
       desktopName = "Joplin";
       exec = "joplin-desktop %U";
       icon = "joplin";
       comment = "Joplin for Desktop";
       categories = [ "Office" ];
-      startupWMClass = "joplin-app-desktop";
+      startupWMClass = "appimagekit-joplin";
       mimeTypes = [ "x-scheme-handler/joplin" ];
     })
   ];
