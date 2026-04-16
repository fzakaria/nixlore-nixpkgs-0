From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] openloco: update fmt
Date: Thu, 16 Apr 2026 19:11:15 +0000
Message-ID: <510690.patch.7697dda01863@nixpkgs.nixlore.dev>
In-Reply-To: <510690@nixpkgs.nixlore.dev>
References: <510690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510690/commits/7697dda0186310bcf996ad578f8c90ba84144dc7
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openloco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/openloco/default.nix b/pkgs/games/openloco/default.nix
index acaf1a9fbcf1..f6c8dad0ed3b 100644
--- a/pkgs/games/openloco/default.nix
+++ b/pkgs/games/openloco/default.nix
@@ -10,7 +10,7 @@
   openal,
   pkg-config,
   yaml-cpp,
-  fmt_11,
+  fmt,
   libx11,
 }:
 let
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     libzip
     openal
     yaml-cpp
-    fmt_11
+    fmt
     libx11
   ];
 
