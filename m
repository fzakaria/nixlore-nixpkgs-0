From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigbee2mqtt: 2.14.2 -> 2.14.3
Date: Tue, 03 Nov 2026 17:42:17 +0000
Message-ID: <582761.patch.8850b5c82796@nixpkgs.nixlore.dev>
In-Reply-To: <582761@nixpkgs.nixlore.dev>
References: <582761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582761/commits/8850b5c82796b4b88caff1fe0f21787c57424548
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Koenkk/zigbee2mqtt/releases/tag/2.14.3
---
 pkgs/by-name/zi/zigbee2mqtt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zigbee2mqtt/package.nix b/pkgs/by-name/zi/zigbee2mqtt/package.nix
index 5df1e8c28852..9c9c41fa2af6 100644
--- a/pkgs/by-name/zi/zigbee2mqtt/package.nix
+++ b/pkgs/by-name/zi/zigbee2mqtt/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zigbee2mqtt";
-  version = "2.14.2";
+  version = "2.14.3";
 
   src = fetchFromGitHub {
     owner = "Koenkk";
     repo = "zigbee2mqtt";
     tag = finalAttrs.version;
-    hash = "sha256-az/mbrflILDWSu3kIA280dJWqTlImh1s7FvHeu/DKe4=";
+    hash = "sha256-Vz2zeVkO+L4/T1oagF6htU0oMFwJ6QrJ/WXEbYdymNQ=";
   };
 
   postPatch = ''
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-D4qF40ZyyqHjveLvu56Vy6lRJF6LxxhU+79KlfLYhN4=";
+    hash = "sha256-fdGPwyFR1hRJxaJRgayFLe/9xu3SkRm8fKDgSLX/wRY=";
   };
 
   nativeBuildInputs = [
