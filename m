From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] widelands: drop unused lua input
Date: Mon, 05 Oct 2026 05:57:08 +0000
Message-ID: <570393.patch.4546ed8c6668@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/4546ed8c66687e8abe5f731f5b79bac5689fe7ed
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/widelands/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index ccc9bc3bb6f1..0fd2c8770e3b 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -18,7 +18,6 @@
   icu,
   installShellFiles,
   libpng,
-  lua,
   python3,
   zlib,
   minizip,
@@ -73,7 +72,6 @@ stdenv.mkDerivation rec {
     glew
     icu
     libpng
-    lua
     python3
     zlib
     minizip
