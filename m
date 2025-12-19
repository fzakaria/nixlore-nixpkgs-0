From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cuda: remove gimp3
Date: Fri, 19 Dec 2025 03:13:39 +0000
Message-ID: <472257.patch.72629cf4a69c@nixpkgs.nixlore.dev>
In-Reply-To: <472257@nixpkgs.nixlore.dev>
References: <472257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472257/commits/72629cf4a69c545682c5513119d26c762147c84b
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 9ca2ab7dc30f..f127fea62d18 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -91,7 +91,6 @@ let
       firefox-devedition-unwrapped = linux;
       freecad = linux;
       gimp = linux;
-      gimp3 = linux;
       gpu-screen-recorder = linux;
       gst_all_1.gst-plugins-bad = linux;
       jellyfin-ffmpeg = linux;
