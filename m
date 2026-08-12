From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "ultrastardx: use ffmpeg 8"
Date: Wed, 12 Aug 2026 14:58:32 +0000
Message-ID: <551914.patch.802010da2627@nixpkgs.nixlore.dev>
In-Reply-To: <551914@nixpkgs.nixlore.dev>
References: <551914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551914/commits/802010da2627c089deba8a570aba7e8cbd73c227
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ultrastardx has been upgraded to 2026.8.0, which includes support for
ffmpeg 9.

This reverts commit 343afc889fa4900f4525ac3a458add93a8d12e92.
---
 pkgs/by-name/ul/ultrastardx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
index b151a7262a8a..62faa1801652 100644
--- a/pkgs/by-name/ul/ultrastardx/package.nix
+++ b/pkgs/by-name/ul/ultrastardx/package.nix
@@ -15,7 +15,7 @@
   SDL2_mixer,
   SDL2_net,
   SDL2_ttf,
-  ffmpeg_8,
+  ffmpeg,
   sqlite,
   zlib,
   libx11,
@@ -39,7 +39,7 @@ let
     libx11
     libGLU
     libGL
-    ffmpeg_8
+    ffmpeg
   ];
 
 in
