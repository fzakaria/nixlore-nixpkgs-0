From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotatogram-desktop: 1.4.9-unstable-2026-07-03 -> 1.4.9-unstable-2026-10-06
Date: Fri, 09 Oct 2026 19:43:10 +0000
Message-ID: <572227.patch.17de21836135@nixpkgs.nixlore.dev>
In-Reply-To: <572227@nixpkgs.nixlore.dev>
References: <572227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572227/commits/17de218361352b9e3402a6bf8818a181e6f32763
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2a1ace7d0fdc9ac967396f53a5166acbe0e0d9a1)
---
 .../telegram/kotatogram-desktop/default.nix                 | 6 +++---
 .../telegram/telegram-desktop/unwrapped.nix                 | 1 +
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index f4402d9798d8..445fefe3274c 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -13,13 +13,13 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: {
     pname = "kotatogram-desktop-unwrapped";
-    version = "${version}-unstable-2026-07-03";
+    version = "${version}-unstable-2026-10-06";
 
     src = fetchFromGitHub {
       owner = "kotatogram";
       repo = "kotatogram-desktop";
-      rev = "7263a1b53c9e6b45a416532644fff7a4c7f90d54";
-      hash = "sha256-xOfHZ7oUJKk65j7o/AgxtFfc5NqsAoA9E+8U6rHlSmc=";
+      rev = "4561e1a33bb55feb692282d8ae5ba1bf6f7a72f3";
+      hash = "sha256-P+EDqXzRokgBmf6xbu9g/2wgKfUPKps/GQSXUXojlNI=";
       fetchSubmodules = true;
     };
 
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 9d4aff8b32a1..671527da0d2c 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -51,6 +51,7 @@ let
   needsPangoTlottie = [
     "64gram-unwrapped"
     "ayugram-desktop-unwrapped"
+    "kotatogram-desktop-unwrapped"
     "telegram-desktop-unwrapped"
   ];
 in
