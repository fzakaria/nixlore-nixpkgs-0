From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-supergrafx: 0-unstable-2026-04-20 -> 0-unstable-2026-10-06
Date: Wed, 14 Oct 2026 06:13:34 +0000
Message-ID: <573907.patch.e80eeb6250e7@nixpkgs.nixlore.dev>
In-Reply-To: <573907@nixpkgs.nixlore.dev>
References: <573907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573907/commits/e80eeb6250e7f54edcae359a8b29f19a7472ce18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/li/libretroPackages/cores/beetle-supergrafx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-supergrafx.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-supergrafx.nix
index bb788174d48e..88d4484fefac 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-supergrafx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-supergrafx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-supergrafx";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-10-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-supergrafx-libretro";
-    rev = "3c6fcd3deded54ebecd69408f108407ac03d11b5";
-    hash = "sha256-VO8Bn67n3D9fxbbTxwbf9iKLDueIi98zIso1qMQcrMI=";
+    rev = "9c11dcd213a79d57d2c86313971631af801f2cdc";
+    hash = "sha256-m4G8XAyae9kBz5Zf3NWhQBJy4n7nHdiEH0BjaqNt8pM=";
   };
 
   makefile = "Makefile";
