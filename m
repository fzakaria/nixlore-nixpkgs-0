From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gambatte: 0-unstable-2026-08-21 -> 0-unstable-2026-10-30
Date: Sat, 31 Oct 2026 23:09:08 +0000
Message-ID: <581573.patch.851bf9ed5559@nixpkgs.nixlore.dev>
In-Reply-To: <581573@nixpkgs.nixlore.dev>
References: <581573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581573/commits/851bf9ed5559090b90f6e36b9f7971ab0caa9459
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gambatte.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
index 22ab2b6ea3a7..a9ccb61a7392 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gambatte";
-  version = "0-unstable-2026-08-21";
+  version = "0-unstable-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gambatte-libretro";
-    rev = "d9d6cd06382d1ced30de34d56d3609452323dab1";
-    hash = "sha256-9+llRkHhmaIeExUigY7/Ed+/hBshU+Qda5ykxoXLT+w=";
+    rev = "77f2567d718b8973d02caa2daa8dce4953faf811";
+    hash = "sha256-8iYMgRVI1sdU7GBK1lj27Ym5DY0AkUr4rpL+4i93Xm0=";
   };
 
   meta = {
