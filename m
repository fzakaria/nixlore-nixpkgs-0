From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ytdownloader: pin electron version
Date: Fri, 21 Aug 2026 15:00:41 +0000
Message-ID: <555088.patch.5538fbf10c9f@nixpkgs.nixlore.dev>
In-Reply-To: <555088@nixpkgs.nixlore.dev>
References: <555088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555088/commits/5538fbf10c9f471a6f3f035ab60ac5ac258af711
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f304b4ea2144658d14f0133ac1cfe3cb90b6f859)
---
 pkgs/by-name/yt/ytdownloader/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
index 12458bf88c85..da7a15d5380c 100644
--- a/pkgs/by-name/yt/ytdownloader/package.nix
+++ b/pkgs/by-name/yt/ytdownloader/package.nix
@@ -7,9 +7,11 @@
   ffmpeg-headless,
   yt-dlp,
   makeDesktopItem,
-  electron,
+  electron_41,
 }:
-
+let
+  electron = electron_41;
+in
 buildNpmPackage rec {
   pname = "ytDownloader";
   version = "3.19.3";
