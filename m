From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anydesk: 8.1.0 -> 8.1.1
Date: Sat, 21 Nov 2026 20:15:47 +0000
Message-ID: <591447.patch.0b8de702ca1d@nixpkgs.nixlore.dev>
In-Reply-To: <591447@nixpkgs.nixlore.dev>
References: <591447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591447/commits/0b8de702ca1d2c5dab1a580768ad3e741dc1830a
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anydesk/package.nix | 6 +-----
 pkgs/by-name/an/anydesk/pin.json    | 6 +++---
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index c48197b88452..c495bcec2692 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -4,8 +4,6 @@
   fetchurl,
   makeWrapper,
   makeDesktopItem,
-  writeShellScript,
-  jq,
   atk,
   cairo,
   gdk-pixbuf,
@@ -163,9 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
       --set GTK_THEME Adwaita
   '';
 
-  passthru = {
-    updateScript = ./update.sh;
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     inherit description;
diff --git a/pkgs/by-name/an/anydesk/pin.json b/pkgs/by-name/an/anydesk/pin.json
index 094b142df38b..c55410c33f82 100644
--- a/pkgs/by-name/an/anydesk/pin.json
+++ b/pkgs/by-name/an/anydesk/pin.json
@@ -1,5 +1,5 @@
 {
-  "version": "8.1.0",
-  "x86_64-linux": "sha256-zS5P2eyTHZY7cBW8mQ2Q6M0lXcx9VZZTtpG3Bb6u7IQ=",
-  "aarch64-linux": "sha256-l0km/Ye6w1oL/j2ruC6oHMJc4uwSNqoMe9MkAEIwqhI="
+  "version": "8.1.1",
+  "x86_64-linux": "sha256-fYucXuNGRlf99aXJK7PXsbRVNktouLvCpQ+67hmxEsE=",
+  "aarch64-linux": "sha256-9t+0nDxclL8RjCMO3jFSSlyRiQvjoYKqqgDVrQanPN8="
 }
