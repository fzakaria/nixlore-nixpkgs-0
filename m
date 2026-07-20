From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] Revert "telegram-desktop: build with minizip-ng"
Date: Mon, 20 Jul 2026 18:13:59 +0000
Message-ID: <543925.patch.cf5646ddf89d@nixpkgs.nixlore.dev>
In-Reply-To: <543925@nixpkgs.nixlore.dev>
References: <543925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543925/commits/cf5646ddf89d9b622126beb082a80f3be7198c21
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 972f98b1b374b41b3bde77cae0db073627e02ce9.
---
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 903218de8b30..880bc4da4c05 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -20,7 +20,7 @@
   ffmpeg_6,
   protobuf,
   openal-soft,
-  minizip-ng,
+  minizip,
   range-v3,
   tl-expected,
   hunspell,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     xxhash
     ffmpeg_6
     openal-soft
-    minizip-ng
+    minizip
     range-v3
     tl-expected
     rnnoise
