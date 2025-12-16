From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex-desktop: add libgbm to satisfy auto-patchelf
Date: Tue, 16 Dec 2025 21:40:44 +0000
Message-ID: <471465.patch.c36097712f69@nixpkgs.nixlore.dev>
In-Reply-To: <471465@nixpkgs.nixlore.dev>
References: <471465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471465/commits/c36097712f69c6b0f5b802d4903be63d07c8eb47
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index af6b07a8bb5e..cd87a13beba3 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -9,6 +9,7 @@
   lib,
   libdrm,
   libedit,
+  libgbm,
   libpulseaudio,
   libva,
   libxkbcommon,
@@ -58,6 +59,7 @@ let
       elfutils
       ffmpeg_6-headless
       libedit
+      libgbm
       libpulseaudio
       libva
       libxkbcommon
