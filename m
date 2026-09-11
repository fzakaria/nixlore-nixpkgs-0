From: "RumBugen" <vladislavwanner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anydesk: remove polkit_gnome dependency
Date: Fri, 11 Sep 2026 07:16:25 +0000
Message-ID: <562184.patch.9d9aaabc2bd4@nixpkgs.nixlore.dev>
In-Reply-To: <562184@nixpkgs.nixlore.dev>
References: <562184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562184/commits/9d9aaabc2bd43dd604492efb67686d66f26cfabc
X-GitHub-Login: RumBugen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anydesk/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 28c2e9e83788..9040328d192d 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -37,7 +37,6 @@
   freetype,
   fontconfig,
   polkit,
-  polkit_gnome,
   pciutils,
   copyDesktopItems,
   pulseaudio,
@@ -86,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     fontconfig
     polkit
-    polkit_gnome
     pulseaudio
     libxcb
     libxkbfile
