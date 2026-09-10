From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-vb: 0-unstable-2026-07-29 -> 0-unstable-2026-08-23
Date: Thu, 10 Sep 2026 17:38:51 +0000
Message-ID: <561960.patch.9cba65040098@nixpkgs.nixlore.dev>
In-Reply-To: <561960@nixpkgs.nixlore.dev>
References: <561960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561960/commits/9cba65040098b4a1d9c64299463321b9dd8722c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix
index 8b6052e8ba0a..4bcdb8c68117 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-vb";
-  version = "0-unstable-2026-07-29";
+  version = "0-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-vb-libretro";
-    rev = "3f53a40bf8aa18777514fd4b220960427e312a3f";
-    hash = "sha256-mIgLMgJnoGmlWSS6Z4x5GfJGV5fZxqFtLT5BdI+rgaI=";
+    rev = "83ed42608601fb7b01d41e4f8fb2007a37b8c84e";
+    hash = "sha256-ctjoQHdrZdb0QVxEpcsfhbqYrNp5R8oaC6xNrYxBG7g=";
   };
 
   makefile = "Makefile";
