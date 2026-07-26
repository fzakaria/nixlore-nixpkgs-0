From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ytdownloader: pin electron version
Date: Sun, 26 Jul 2026 14:23:03 +0000
Message-ID: <545971.patch.f304b4ea2144@nixpkgs.nixlore.dev>
In-Reply-To: <545971@nixpkgs.nixlore.dev>
References: <545971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545971/commits/f304b4ea2144658d14f0133ac1cfe3cb90b6f859
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytdownloader/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
index 7725aae9d0bc..6d5288b2d581 100644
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
   version = "3.22.0";
