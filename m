From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2003: 0-unstable-2026-07-28 -> 0-unstable-2026-09-26
Date: Sat, 03 Oct 2026 00:48:08 +0000
Message-ID: <569630.patch.f967a4ee8623@nixpkgs.nixlore.dev>
In-Reply-To: <569630@nixpkgs.nixlore.dev>
References: <569630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569630/commits/f967a4ee8623a4976beb7466e6ba6203e38f81ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2003.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
index bbf91a72d319..18168c622972 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mame2003";
-  version = "0-unstable-2026-07-28";
+  version = "0-unstable-2026-09-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-libretro";
-    rev = "259339e92d5f63e4b293ce0d42a069f9e8ba2a6a";
-    hash = "sha256-a7Sltbj1/r+fqHUZ4UqO0TqEgiWyzVe59KbBizFAt1A=";
+    rev = "b9ac708f922386a0ae1f2379dbb31b60d7ec7b25";
+    hash = "sha256-idaH5SQKuM1MLTHn3qhmgGixD/Vb4Ai2OEsGNRz9A5Q=";
   };
 
   # Fix build with GCC 14
