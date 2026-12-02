From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.atari800: 0-unstable-2026-09-01 -> 0-unstable-2026-11-28
Date: Wed, 02 Dec 2026 15:29:01 +0000
Message-ID: <596672.patch.940cb0ec1999@nixpkgs.nixlore.dev>
In-Reply-To: <596672@nixpkgs.nixlore.dev>
References: <596672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596672/commits/940cb0ec1999678337a49b9679caa6f3f76a6951
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/atari800.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/atari800.nix b/pkgs/by-name/li/libretroPackages/cores/atari800.nix
index c31cf056d6ec..fe433f2e275c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/atari800.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/atari800.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "atari800";
-  version = "0-unstable-2026-09-01";
+  version = "0-unstable-2026-11-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-atari800";
-    rev = "4e7fbc73765c1a9670c7506616046ad1d4ccda51";
-    hash = "sha256-U5fP0mQjqhOmynqYoQuV3mF+svUbfBjxiKYEN2W2+4U=";
+    rev = "87ed799f7c7f4366f4253169a1cddc7efb9ab80d";
+    hash = "sha256-6jb9g/BYN69fV23iFqlTh9cP0kRoQnE6nyw45DrZhfM=";
   };
 
   makefile = "Makefile";
