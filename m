From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.blastem: 0-unstable-2026-11-21 -> 0-unstable-2026-11-25
Date: Wed, 02 Dec 2026 02:41:44 +0000
Message-ID: <596384.patch.5086383f5e55@nixpkgs.nixlore.dev>
In-Reply-To: <596384@nixpkgs.nixlore.dev>
References: <596384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596384/commits/5086383f5e55c262050aaa8fdb61373214009c37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/blastem.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/blastem.nix b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
index f96bab60b0f6..da2fe502d986 100644
--- a/pkgs/by-name/li/libretroPackages/cores/blastem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "blastem";
-  version = "0-unstable-2026-11-21";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "blastem";
-    rev = "aa11275a99b3ea0ee477fed2844bb7d9f9faf3f6";
-    hash = "sha256-nSBX8e8ZHx1pGybc6ZKrlDGRZAQOaQHlcJnJ+jZ2OGg=";
+    rev = "1935a96634f89ff43ee43bcdbeb1d7257c70afdb";
+    hash = "sha256-gqqWFVLxDf8u9LwPDdGvQdlCYvINeEAFezokkw8r55Q=";
   };
 
   # cpu_dsl.py generates the CPU cores at build time
