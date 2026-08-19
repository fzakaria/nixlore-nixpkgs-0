From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spotify: (darwin) 1.2.94.583 -> 1.2.98.301
Date: Wed, 19 Aug 2026 13:10:29 +0000
Message-ID: <554303.patch.429c4e9600b8@nixpkgs.nixlore.dev>
In-Reply-To: <554303@nixpkgs.nixlore.dev>
References: <554303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554303/commits/429c4e9600b834d988fa820618670cc9177b7631
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify/darwin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index 4aef9982b90e..232908720a79 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -11,14 +11,14 @@
 stdenv.mkDerivation {
   inherit pname;
 
-  version = "1.2.94.583";
+  version = "1.2.98.301";
 
   # WARNING: This Wayback Machine URL redirects to the closest timestamp.
   # Future maintainers must manually check the timestamp exists and exactly matches at:
   # https://web.archive.org/web/*/https://download.scdn.co/SpotifyARM64.dmg
   src = fetchurl {
-    url = "https://web.archive.org/web/20260712124054/https://download.scdn.co/SpotifyARM64.dmg";
-    hash = "sha256-euPw73U9VWSppHFoB8JPHqOFFop66S0bbcVaJty/gY4=";
+    url = "https://web.archive.org/web/20260829115632/https://download.scdn.co/SpotifyARM64.dmg";
+    hash = "sha256-iFLqFQXKPkeCHfzB6hshbZDWjumKN2u4Bj7lvl8waUY=";
   };
 
   nativeBuildInputs = [ undmg ];
