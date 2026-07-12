From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spotify: (darwin) 1.2.92.147 -> 1.2.94.583
Date: Sun, 12 Jul 2026 13:27:36 +0000
Message-ID: <541041.patch.b82c79fbfd30@nixpkgs.nixlore.dev>
In-Reply-To: <541041@nixpkgs.nixlore.dev>
References: <541041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541041/commits/b82c79fbfd30cdaa044c28fee5b33925fb08e400
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify/darwin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index b4ecae09c949..4aef9982b90e 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -11,14 +11,14 @@
 stdenv.mkDerivation {
   inherit pname;
 
-  version = "1.2.92.147";
+  version = "1.2.94.583";
 
   # WARNING: This Wayback Machine URL redirects to the closest timestamp.
   # Future maintainers must manually check the timestamp exists and exactly matches at:
   # https://web.archive.org/web/*/https://download.scdn.co/SpotifyARM64.dmg
   src = fetchurl {
-    url = "https://web.archive.org/web/20260607203830/https://download.scdn.co/SpotifyARM64.dmg";
-    hash = "sha256-rQuvF7LWHBR3q8GJQWO671n1NRDKinQps+zYfXPktrU=";
+    url = "https://web.archive.org/web/20260712124054/https://download.scdn.co/SpotifyARM64.dmg";
+    hash = "sha256-euPw73U9VWSppHFoB8JPHqOFFop66S0bbcVaJty/gY4=";
   };
 
   nativeBuildInputs = [ undmg ];
