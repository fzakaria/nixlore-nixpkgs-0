From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] telegram-desktop.tg_owt: 0-unstable-2026-10-07 -> 0-unstable-2026-10-13
Date: Wed, 21 Oct 2026 01:15:32 +0000
Message-ID: <576625.patch.2380d0308dfa@nixpkgs.nixlore.dev>
In-Reply-To: <576625@nixpkgs.nixlore.dev>
References: <576625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576625/commits/2380d0308dfa259b82a27cfa42c0cc94ea299494
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/desktop-app/tg_owt/compare/d1cf250ea73de26c4c1f0a3c8173eb2648efbb04...07fb35bc33b3e79125a1beab7690e830f183f5d8
---
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index 8e1cf1af8782..83ed824ea5c1 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -33,13 +33,13 @@
 
 stdenv.mkDerivation {
   pname = "tg_owt";
-  version = "0-unstable-2026-10-07";
+  version = "0-unstable-2026-10-13";
 
   src = fetchFromGitHub {
     owner = "desktop-app";
     repo = "tg_owt";
-    rev = "d1cf250ea73de26c4c1f0a3c8173eb2648efbb04";
-    hash = "sha256-jqa1X5xdkrYhjjztVaouZfmC3CRiRxD8Vk7O7WJJkHM=";
+    rev = "07fb35bc33b3e79125a1beab7690e830f183f5d8";
+    hash = "sha256-yQYIfDvwuX5vEnutqZlR7sBZvTkjC6/D9btE+X86+B4=";
     fetchSubmodules = true;
   };
 
