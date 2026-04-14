From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heptabase: 1.87.2 -> 1.98.4
Date: Tue, 14 Apr 2026 12:40:11 +0000
Message-ID: <509953.patch.9e25eb0c88c2@nixpkgs.nixlore.dev>
In-Reply-To: <509953@nixpkgs.nixlore.dev>
References: <509953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509953/commits/9e25eb0c88c2c4cba3fdf8d5e8e46548ae4a9987
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heptabase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/heptabase/package.nix b/pkgs/by-name/he/heptabase/package.nix
index 62519c6e81ca..3430fa525815 100644
--- a/pkgs/by-name/he/heptabase/package.nix
+++ b/pkgs/by-name/he/heptabase/package.nix
@@ -5,10 +5,10 @@
 }:
 let
   pname = "heptabase";
-  version = "1.87.2";
+  version = "1.98.4";
   src = fetchurl {
     url = "https://github.com/heptameta/project-meta/releases/download/v${version}/Heptabase-${version}.AppImage";
-    hash = "sha256-6O6ksa0mCUoAfXW8jzh1n7zAfLZTA45va9o6J2ghKgU=";
+    hash = "sha256-ql9q1HayF7NbKjFftRafbLVaN1y3pBwVQk/tArNimhg=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
