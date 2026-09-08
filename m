From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dosbox: 0-unstable-2026-04-20 -> 0-unstable-2026-09-05
Date: Tue, 08 Sep 2026 20:26:30 +0000
Message-ID: <561409.patch.ba54c6cdef21@nixpkgs.nixlore.dev>
In-Reply-To: <561409@nixpkgs.nixlore.dev>
References: <561409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561409/commits/ba54c6cdef210e501335bb50c5fe13eedf1e85b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/dosbox.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dosbox.nix b/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
index a8f4d16bff88..82ab31c51be2 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "dosbox";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-09-05";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dosbox-libretro";
-    rev = "4024bf0048c261db58ef98cb5e16de291c429f4e";
-    hash = "sha256-sHq4xObXvgpaEnqtjJikN8g/io6FQdZWztifzSGPdH4=";
+    rev = "988aa330d10b1423873ebfd8dcb6106df2538c44";
+    hash = "sha256-yRipBvCzDyceBI35iHFMZPpl7md5fImRAQ8Azr7z9Rs=";
   };
 
   env.CXXFLAGS = "-std=gnu++11";
