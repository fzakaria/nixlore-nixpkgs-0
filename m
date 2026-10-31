From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] telegram-desktop.tg_owt: 0-unstable-2026-10-13 -> 0-unstable-2026-10-30
Date: Sat, 31 Oct 2026 22:55:40 +0000
Message-ID: <581569.patch.7822fb5daac4@nixpkgs.nixlore.dev>
In-Reply-To: <581569@nixpkgs.nixlore.dev>
References: <581569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581569/commits/7822fb5daac488b782985c7e64b17948845e487e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/desktop-app/tg_owt/compare/07fb35bc33b3e79125a1beab7690e830f183f5d8...020feec5c040fdae2cf752c2c2be62ddde7c236d
---
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index 83ed824ea5c1..d663b41f7c3e 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -33,13 +33,13 @@
 
 stdenv.mkDerivation {
   pname = "tg_owt";
-  version = "0-unstable-2026-10-13";
+  version = "0-unstable-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "desktop-app";
     repo = "tg_owt";
-    rev = "07fb35bc33b3e79125a1beab7690e830f183f5d8";
-    hash = "sha256-yQYIfDvwuX5vEnutqZlR7sBZvTkjC6/D9btE+X86+B4=";
+    rev = "020feec5c040fdae2cf752c2c2be62ddde7c236d";
+    hash = "sha256-8flLg97e24E+YBBOBZfrb5+wv7dqY2QdENqvC3ShCIo=";
     fetchSubmodules = true;
   };
 
