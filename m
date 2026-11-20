From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2003-plus: 0-unstable-2026-11-07 -> 0-unstable-2026-11-19
Date: Fri, 20 Nov 2026 05:20:45 +0000
Message-ID: <590739.patch.4122f7f8f024@nixpkgs.nixlore.dev>
In-Reply-To: <590739@nixpkgs.nixlore.dev>
References: <590739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590739/commits/4122f7f8f024808e1ef174fd39f54d12ce1f8b93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
index e5f45c4d94a3..6abd2adbe996 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mame2003-plus";
-  version = "0-unstable-2026-11-07";
+  version = "0-unstable-2026-11-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-plus-libretro";
-    rev = "dff0ba63654f4e93a24182e8aa018b174357a3e8";
-    hash = "sha256-jtkNbBQ/kwhhWQLb2I5W4ofNNiWB5Yuu4QaYgT1eqCk=";
+    rev = "2a60eda71ae0fea543a76a43b5d58086a5485256";
+    hash = "sha256-LaedA0ENk1789DTutgGGkWIZmUGRBsqSJzaMPnVg9eI=";
   };
 
   makefile = "Makefile";
