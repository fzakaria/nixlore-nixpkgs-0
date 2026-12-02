From: "Aleksandr Krotov" <aldkrotov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chiaki-ng: use default ffmpeg
Date: Wed, 02 Dec 2026 04:35:42 +0000
Message-ID: <596423.patch.8768ffc0f167@nixpkgs.nixlore.dev>
In-Reply-To: <596423@nixpkgs.nixlore.dev>
References: <596423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596423/commits/8768ffc0f167904d604adece6c01e0f59cc88af4
X-GitHub-Login: AzazKamaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed ffmpeg 9 compatibility in v1.10.1
---
 pkgs/by-name/ch/chiaki-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chiaki-ng/package.nix b/pkgs/by-name/ch/chiaki-ng/package.nix
index b7cbeb7cd17b..61ee0e675b15 100644
--- a/pkgs/by-name/ch/chiaki-ng/package.nix
+++ b/pkgs/by-name/ch/chiaki-ng/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   protobuf,
   python3,
-  ffmpeg_8,
+  ffmpeg,
   libopus,
   SDL2,
   libevdev,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    ffmpeg_8
+    ffmpeg
     libopus
     kdePackages.qtbase
     kdePackages.qtmultimedia
