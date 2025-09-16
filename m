From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] previewqt: drop `libdevil` dependency
Date: Tue, 16 Sep 2025 16:03:07 +0000
Message-ID: <443479.patch.5451732f5de6@nixpkgs.nixlore.dev>
In-Reply-To: <443479@nixpkgs.nixlore.dev>
References: <443479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443479/commits/5451732f5de6ff689bf075c11bbe76c3fba36066
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Optional dependency along with like ten other format‐reading
libraries, including our favourite FreeImage.
---
 pkgs/by-name/pr/previewqt/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pr/previewqt/package.nix b/pkgs/by-name/pr/previewqt/package.nix
index 48d517c67a7d..cf11c5a3b3aa 100644
--- a/pkgs/by-name/pr/previewqt/package.nix
+++ b/pkgs/by-name/pr/previewqt/package.nix
@@ -6,7 +6,6 @@
   fetchFromGitLab,
   imagemagick,
   libarchive,
-  libdevil,
   libraw,
   mpv,
   pkg-config,
@@ -38,7 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     exiv2
     imagemagick
     libarchive
-    libdevil
     libraw
     mpv
     resvg
