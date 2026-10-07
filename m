From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] svp: fix eval error
Date: Wed, 07 Oct 2026 07:01:11 +0000
Message-ID: <571200.patch.08f2877b3544@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/08f2877b3544199ea4f8a93a499a3bf1c6200f67
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/svp/package.nix b/pkgs/by-name/sv/svp/package.nix
index 02ffe3e53ee1..ab4e55716937 100644
--- a/pkgs/by-name/sv/svp/package.nix
+++ b/pkgs/by-name/sv/svp/package.nix
@@ -10,10 +10,10 @@
   socat,
   jq,
   kdePackages,
+  python3Packages,
   ffmpeg,
   libmediainfo,
   libusb1,
-  vapoursynth,
   libx11,
   systemdLibs,
   openssl,
@@ -52,7 +52,7 @@ let
     ffmpeg.bin
     libmediainfo
     libusb1
-    vapoursynth
+    python3Packages.vapoursynth
     libx11
     systemdLibs
     openssl
