From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qstopmotion: remove unused pcre
Date: Sat, 30 May 2026 08:58:31 +0000
Message-ID: <525884.patch.7b4ecab2a6d0@nixpkgs.nixlore.dev>
In-Reply-To: <525884@nixpkgs.nixlore.dev>
References: <525884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525884/commits/7b4ecab2a6d0247f54da2dd0d495135132164684
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre is EOL and there are no references to "pcre" in the source code.

Ref. https://github.com/NixOS/nixpkgs/issues/356387.
---
 pkgs/by-name/qs/qstopmotion/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/qs/qstopmotion/package.nix b/pkgs/by-name/qs/qstopmotion/package.nix
index 7a4cf0fc8c03..3e75ade16fa7 100644
--- a/pkgs/by-name/qs/qstopmotion/package.nix
+++ b/pkgs/by-name/qs/qstopmotion/package.nix
@@ -17,7 +17,6 @@
 
   # buildInputs
   guvcview,
-  pcre,
   v4l-utils,
 
   ffmpeg,
@@ -59,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.qtxmlpatterns
     libsForQt5.qwt
     libv4l
-    pcre
     v4l-utils
   ];
 
