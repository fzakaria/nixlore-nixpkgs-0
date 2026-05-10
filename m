From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashlink: remove unused pcre dependency
Date: Sun, 10 May 2026 07:57:57 +0000
Message-ID: <518615.patch.4b47adbb8ab5@nixpkgs.nixlore.dev>
In-Reply-To: <518615@nixpkgs.nixlore.dev>
References: <518615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518615/commits/4b47adbb8ab53819f09cb584bc7e1b140339c7b1
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashlink/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ha/hashlink/package.nix b/pkgs/by-name/ha/hashlink/package.nix
index 2e0a6a731606..27f7118cd6c2 100644
--- a/pkgs/by-name/ha/hashlink/package.nix
+++ b/pkgs/by-name/ha/hashlink/package.nix
@@ -12,7 +12,6 @@
   libvorbis,
   mbedtls,
   openal,
-  pcre,
   SDL2,
   sqlite,
 }:
@@ -45,7 +44,6 @@ stdenv.mkDerivation rec {
     libvorbis
     mbedtls
     openal
-    pcre
     SDL2
     sqlite
   ];
