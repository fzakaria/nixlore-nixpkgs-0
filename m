From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tenacity: remove unused dependency pcre
Date: Sat, 30 May 2026 11:02:39 +0000
Message-ID: <525916.patch.7c7a27cf5c70@nixpkgs.nixlore.dev>
In-Reply-To: <525916@nixpkgs.nixlore.dev>
References: <525916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525916/commits/7c7a27cf5c7094738a5f8ed6988cd25d9f16be20
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenacity/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index 085c68528982..b871e9db42b9 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -33,7 +33,6 @@
   libopus,
   ffmpeg_7,
   soundtouch,
-  pcre,
   portaudio,
   linuxHeaders,
   at-spi2-core,
@@ -150,7 +149,6 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     lilv
     lv2
-    pcre
     portaudio
     serd
     sord
