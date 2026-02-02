From: "Fordna" <7152014+Chownio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update source URL for libfprint-focaltech package
Date: Mon, 02 Feb 2026 15:39:26 +0000
Message-ID: <486307.patch.09a92419d8ae@nixpkgs.nixlore.dev>
In-Reply-To: <486307@nixpkgs.nixlore.dev>
References: <486307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486307/commits/09a92419d8ae6b9a8294ea8553d83aceb0329e8c
X-GitHub-Login: Chownio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
index 41b7b3129ce3..41de2c9c6bdb 100644
--- a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
+++ b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   version = "1.94.4";
   # https://gitlab.freedesktop.org/libfprint/libfprint/-/merge_requests/413#note_2476573
   src = fetchurl {
-    url = "https://github.com/ftfpteams/RTS5811-FT9366-fingerprint-linux-driver-with-VID-2808-and-PID-a658/raw/b040ccd953c27e26c1285c456b4264e70b36bc3f/libfprint-2-2-${version}+tod1-FT9366_20240627.x86_64.rpm";
+    url = "https://github.com/vladejj/Debian-and-Fedora-fingerprin-setup-for-a658-sensor/raw/refs/heads/main/drivers/fedora/libfprint-2-2-${version}+tod1-FT9366_20240627.x86_64.rpm";
     hash = "sha256-MRWHwBievAfTfQqjs1WGKBnht9cIDj9aYiT3YJ0/CUM=";
   };
 
