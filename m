From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ffmpeg_4: 4.4.6 -> 4.4.7
Date: Mon, 22 Jun 2026 21:48:19 +0000
Message-ID: <534397.patch.45abe5b2d319@nixpkgs.nixlore.dev>
In-Reply-To: <534397@nixpkgs.nixlore.dev>
References: <534397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534397/commits/45abe5b2d3192094b50e5d220611c78343b41ebd
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FFmpeg/FFmpeg/blob/n4.4.7/Changelog
(cherry picked from commit 2dbc8d9a6615f2851526fc3faec1c9383ef65965)
---
 pkgs/development/libraries/ffmpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index fb761f6f7c7c..d893c29b8db7 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -16,8 +16,8 @@ let
     );
 
   v4 = {
-    version = "4.4.6";
-    hash = "sha256-IM+1+WJWHuUNHZCVs+eKlmaEkfbvay4vQ2I/GbV1fqk=";
+    version = "4.4.7";
+    hash = "sha256-A/75BOHNhoal0VLJPOoQmyBHF4BIVk8iZOdM3RBU6iE=";
   };
 
   v6 = {
