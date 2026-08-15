From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chiaki-ng: pin ffmpeg_8
Date: Sat, 15 Aug 2026 03:10:52 +0000
Message-ID: <552863.patch.be42808c213d@nixpkgs.nixlore.dev>
In-Reply-To: <552863@nixpkgs.nixlore.dev>
References: <552863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552863/commits/be42808c213d94d7e97867ee8af7ba4335f4bd42
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chiaki-ng/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chiaki-ng/package.nix b/pkgs/by-name/ch/chiaki-ng/package.nix
index d86a823ea27e..9055a91ae94c 100644
--- a/pkgs/by-name/ch/chiaki-ng/package.nix
+++ b/pkgs/by-name/ch/chiaki-ng/package.nix
@@ -1,13 +1,12 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   stdenv,
   cmake,
   pkg-config,
   protobuf,
   python3,
-  ffmpeg,
+  ffmpeg_8,
   libopus,
   SDL2,
   libevdev,
@@ -54,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    ffmpeg
+    ffmpeg_8
     libopus
     kdePackages.qtbase
     kdePackages.qtmultimedia
