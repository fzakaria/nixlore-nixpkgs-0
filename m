From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-desktop: build with minizip-ng
Date: Thu, 12 Mar 2026 01:14:16 +0000
Message-ID: <499107.patch.3bc0e57acfce@nixpkgs.nixlore.dev>
In-Reply-To: <499107@nixpkgs.nixlore.dev>
References: <499107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499107/commits/3bc0e57acfce7100410331eeecc7f989d36c1b5b
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow breaks with updated minizip.

(cherry picked from commit 972f98b1b374b41b3bde77cae0db073627e02ce9)
---
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 0d93c3d9b056..4ebe3996e9d3 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -19,7 +19,7 @@
   ffmpeg_6,
   protobuf,
   openalSoft,
-  minizip,
+  minizip-ng,
   range-v3,
   tl-expected,
   hunspell,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     xxHash
     ffmpeg_6
     openalSoft
-    minizip
+    minizip-ng
     range-v3
     tl-expected
     rnnoise
