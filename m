From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] telegram-desktop: 6.3.4 -> 6.3.8
Date: Sun, 14 Dec 2025 05:48:09 +0000
Message-ID: <470629.patch.a39ff94aa2ed@nixpkgs.nixlore.dev>
In-Reply-To: <470629@nixpkgs.nixlore.dev>
References: <470629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470629/commits/a39ff94aa2ed429d06a625eb764f8eb91dec990c
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v6.3.6
Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v6.3.7
Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v6.3.8
---
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index c9cbd659aafc..fe7c7b469c72 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -42,14 +42,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "6.3.4";
+  version = "6.3.8";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-0d5PFo0tv8yayHqsd44gvodgbyRb1b5IPXtJahkWjHU=";
+    hash = "sha256-TnVZK+rvZ3gEHyhsyzyfxxx0j28Oh5lup/HtnKH1vOI=";
   };
 
   nativeBuildInputs = [
