From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper-firmware: set pname
Date: Tue, 03 Feb 2026 22:14:59 +0000
Message-ID: <486710.patch.d6a30b0cc6b5@nixpkgs.nixlore.dev>
In-Reply-To: <486710@nixpkgs.nixlore.dev>
References: <486710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486710/commits/d6a30b0cc6b53a3dd036c780c0a0d086a35c81c4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/klipper-firmware.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
index c5c5dbc43fc9..6b812db3a336 100644
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ b/pkgs/servers/klipper/klipper-firmware.nix
@@ -26,8 +26,8 @@ let
     "lib/rp2040_flash/rp2040_flash"
   ];
 in
-stdenv.mkDerivation rec {
-  name = "klipper-firmware-${mcu}-${version}";
+stdenv.mkDerivation {
+  pname = "klipper-firmware-${mcu}";
   version = klipper.version;
   src = klipper.src;
 
