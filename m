From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.virtualjaguar: 0-unstable-2026-04-16 -> 0-unstable-2026-05-01
Date: Fri, 01 May 2026 09:38:19 +0000
Message-ID: <515356.patch.509e6db32257@nixpkgs.nixlore.dev>
In-Reply-To: <515356@nixpkgs.nixlore.dev>
References: <515356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515356/commits/509e6db322572b83d92cf6859aced9b5f207973c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/emulators/libretro/cores/virtualjaguar.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix b/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
index 7bc2cfdb3387..d33c0938c749 100644
--- a/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
+++ b/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "virtualjaguar";
-  version = "0-unstable-2026-04-16";
+  version = "0-unstable-2026-05-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "virtualjaguar-libretro";
-    rev = "dd44259f8dca0ba87068eb2264367c01e131c263";
-    hash = "sha256-prvUvHXOeSWG5BK4mHkkFVnq0xGc3pI09GDNJJvZfgs=";
+    rev = "e04f953915731c15f5f9cb9b8ae44630c901f23f";
+    hash = "sha256-jjF3vyVuxViyZP1wbxZduBhURYylGdS3BKxzKnPBm7Q=";
   };
 
   makefile = "Makefile";
