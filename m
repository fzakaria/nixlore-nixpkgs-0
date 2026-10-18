From: "Falco Peijnenburg" <fpeijnenburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi-ffmpeg-codecs: remove FPtje as maintainer
Date: Sun, 18 Oct 2026 10:34:35 +0000
Message-ID: <575559.patch.089f6ee89bc7@nixpkgs.nixlore.dev>
In-Reply-To: <575559@nixpkgs.nixlore.dev>
References: <575559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575559/commits/089f6ee89bc7741b55622745e98303164fff05cf
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer use NixOS, so I am no longer able to maintain this package.
---
 pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
index 40d3028ac533..273ca478976f 100644
--- a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
+++ b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       betaboon
       cawilliamson
-      fptje
       brw
     ];
     platforms = [
