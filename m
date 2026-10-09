From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] _64gram: 1.2.8 -> 1.2.10
Date: Fri, 09 Oct 2026 10:41:50 +0000
Message-ID: <572088.patch.b5c566799064@nixpkgs.nixlore.dev>
In-Reply-To: <572088@nixpkgs.nixlore.dev>
References: <572088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572088/commits/b5c5667990646dbec5757620cb5662be06851de6
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TDesktop-x64/tdesktop/compare/v1.2.8...v1.2.10

Changelog: https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.2.10
(cherry picked from commit 06a381247f38651455f0c8e500f59116142bd9f7)
---
 .../telegram/telegram-desktop/unwrapped.nix                   | 1 +
 pkgs/by-name/_6/_64gram/package.nix                           | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index edffb4d4c988..9d4aff8b32a1 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -49,6 +49,7 @@
 
 let
   needsPangoTlottie = [
+    "64gram-unwrapped"
     "ayugram-desktop-unwrapped"
     "telegram-desktop-unwrapped"
   ];
diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index 7e5e7122a40d..37ee3b21f262 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -10,13 +10,13 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.2.8";
+    version = "1.2.10";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-B/Gr8QxpIk81/ZFdcLB5Rjo9044p3lflv3jJpmmBsbA=";
+      hash = "sha256-EOXEkXuLJ2p9Y4BBekK7sz5/zkXS570r1npIX6o+o4E=";
       fetchSubmodules = true;
     };
 
