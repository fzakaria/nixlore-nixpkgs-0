From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] qstopmotion: remove unneeded v4l-utils dependency
Date: Tue, 14 Oct 2025 17:56:37 +0000
Message-ID: <452012.patch.3cbfeea3eb4d@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012/commits/3cbfeea3eb4de17fbaed91c7ede6632ddf436646
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this project only depends on the v4l libraries, not the utilities
---
 pkgs/by-name/qs/qstopmotion/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/qs/qstopmotion/package.nix b/pkgs/by-name/qs/qstopmotion/package.nix
index 3e75ade16fa7..8835b9fea86b 100644
--- a/pkgs/by-name/qs/qstopmotion/package.nix
+++ b/pkgs/by-name/qs/qstopmotion/package.nix
@@ -17,7 +17,6 @@
 
   # buildInputs
   guvcview,
-  v4l-utils,
 
   ffmpeg,
 }:
@@ -58,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.qtxmlpatterns
     libsForQt5.qwt
     libv4l
-    v4l-utils
   ];
 
   postPatch = ''
