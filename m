From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amarok: remove unused pcre dependency
Date: Sun, 03 Aug 2025 10:47:16 +0000
Message-ID: <430593.patch.140a9dee05f0@nixpkgs.nixlore.dev>
In-Reply-To: <430593@nixpkgs.nixlore.dev>
References: <430593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430593/commits/140a9dee05f0fec11b514f702f730df59454a49c
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/amarok/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/amarok/default.nix b/pkgs/applications/audio/amarok/default.nix
index b398bf1f4480..75f2d9e807de 100644
--- a/pkgs/applications/audio/amarok/default.nix
+++ b/pkgs/applications/audio/amarok/default.nix
@@ -36,7 +36,6 @@
   lzo,
   lz4,
   mariadb-embedded,
-  pcre,
   snappy,
   taglib,
   taglib_extras,
@@ -93,7 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
     lzo
     mariadb-embedded
-    pcre
     snappy
     taglib
     taglib_extras
