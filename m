From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] musescore: remove lame from inputs
Date: Sat, 16 May 2026 03:34:22 +0000
Message-ID: <520710.patch.45efd52bb9a7@nixpkgs.nixlore.dev>
In-Reply-To: <520710@nixpkgs.nixlore.dev>
References: <520710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520710/commits/45efd52bb9a7464306212f5b6e8aefec07109f94
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really used, but should be brought back once
https://github.com/musescore/MuseScore/pull/32391 is released. See also
https://github.com/musescore/MuseScore/issues/11572#issuecomment-4474931672
---
 pkgs/by-name/mu/musescore/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index 5c8704b3305c..089ca7242f11 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -10,7 +10,6 @@
   alsa-plugins,
   freetype,
   libjack2,
-  lame,
   libogg,
   libpulseaudio,
   libsndfile,
@@ -93,7 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libjack2
     freetype
-    lame
     libogg
     libpulseaudio
     libsndfile
