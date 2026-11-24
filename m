From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gambatte: 0-unstable-2026-10-30 -> 0-unstable-2026-11-20
Date: Tue, 24 Nov 2026 22:53:14 +0000
Message-ID: <592724.patch.cdc08aaa5bd6@nixpkgs.nixlore.dev>
In-Reply-To: <592724@nixpkgs.nixlore.dev>
References: <592724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592724/commits/cdc08aaa5bd618ad9333b2410cf0bfeb3b606fd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gambatte.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
index a9ccb61a7392..98b274760a44 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gambatte";
-  version = "0-unstable-2026-10-30";
+  version = "0-unstable-2026-11-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gambatte-libretro";
-    rev = "77f2567d718b8973d02caa2daa8dce4953faf811";
-    hash = "sha256-8iYMgRVI1sdU7GBK1lj27Ym5DY0AkUr4rpL+4i93Xm0=";
+    rev = "138bcbbf311300a271896bf93a76370c72cab339";
+    hash = "sha256-h/50aUT5lejjS6+6xY2gjktV9Ix6MD2KqQaebajbpwM=";
   };
 
   meta = {
