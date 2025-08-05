From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zombietrackergps: remove with lib
Date: Tue, 05 Aug 2025 04:20:02 +0000
Message-ID: <431086.patch.67d8b9e1757e@nixpkgs.nixlore.dev>
In-Reply-To: <431086@nixpkgs.nixlore.dev>
References: <431086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431086/commits/67d8b9e1757e548c22204e52af4a50d8fc6c81d4
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/zombietrackergps/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/gis/zombietrackergps/default.nix b/pkgs/applications/gis/zombietrackergps/default.nix
index dc297841eba5..46660eef0d97 100644
--- a/pkgs/applications/gis/zombietrackergps/default.nix
+++ b/pkgs/applications/gis/zombietrackergps/default.nix
@@ -45,12 +45,12 @@ stdenv.mkDerivation {
     rev-prefix = "v_";
   };
 
-  meta = with lib; {
+  meta = {
     description = "GPS track manager for Qt using KDE Marble maps";
     homepage = "https://www.zombietrackergps.net/ztgps/";
     changelog = "https://www.zombietrackergps.net/ztgps/history.html";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ sohalt ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ sohalt ];
+    platforms = lib.platforms.linux;
   };
 }
