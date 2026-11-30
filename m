From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2003-plus: 0-unstable-2026-11-19 -> 0-unstable-2026-11-30
Date: Mon, 30 Nov 2026 21:10:13 +0000
Message-ID: <595796.patch.7921c83a262e@nixpkgs.nixlore.dev>
In-Reply-To: <595796@nixpkgs.nixlore.dev>
References: <595796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595796/commits/7921c83a262ebb1f40985881236791146dd6032b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
index 6abd2adbe996..abb2d57baca0 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mame2003-plus";
-  version = "0-unstable-2026-11-19";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-plus-libretro";
-    rev = "2a60eda71ae0fea543a76a43b5d58086a5485256";
-    hash = "sha256-LaedA0ENk1789DTutgGGkWIZmUGRBsqSJzaMPnVg9eI=";
+    rev = "86b12a842ebc229e4ba8cbe3afa363f9eea5d607";
+    hash = "sha256-5eFIEoDg0hbBOHhwTQ+tYQbPagwoHPvTr6/wzpCpVqs=";
   };
 
   makefile = "Makefile";
