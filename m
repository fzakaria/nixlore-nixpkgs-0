From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chessdb: add license
Date: Mon, 04 May 2026 09:41:38 +0000
Message-ID: <516404.patch.99f46446c1b5@nixpkgs.nixlore.dev>
In-Reply-To: <516404@nixpkgs.nixlore.dev>
References: <516404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516404/commits/99f46446c1b5074a8b406334be0a9dd152b3dd6a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://sourceforge.net/projects/chessdb/
---
 pkgs/by-name/ch/chessdb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chessdb/package.nix b/pkgs/by-name/ch/chessdb/package.nix
index f17d43c4204d..d9cb6c9dfee7 100644
--- a/pkgs/by-name/ch/chessdb/package.nix
+++ b/pkgs/by-name/ch/chessdb/package.nix
@@ -36,5 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://chessdb.sourceforge.net/";
     description = "Free chess database";
     platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Only;
   };
 })
