From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ctpv: add coreutils to PATH in wrapper
Date: Wed, 15 Jul 2026 19:27:15 +0000
Message-ID: <542333.patch.d4772e4ad6a1@nixpkgs.nixlore.dev>
In-Reply-To: <542333@nixpkgs.nixlore.dev>
References: <542333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542333/commits/d4772e4ad6a1e7da02d8094cd3e36a3d26c9bad2
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctpv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ct/ctpv/package.nix b/pkgs/by-name/ct/ctpv/package.nix
index f0087e476b8f..1689f5552009 100644
--- a/pkgs/by-name/ct/ctpv/package.nix
+++ b/pkgs/by-name/ct/ctpv/package.nix
@@ -8,6 +8,7 @@
   atool,
   bat,
   chafa,
+  coreutils,
   delta,
   ffmpeg,
   ffmpegthumbnailer,
@@ -46,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
           atool # for archive files
           bat
           chafa # for image files on Wayland
+          coreutils
           delta # for diff files
           ffmpeg
           ffmpegthumbnailer
