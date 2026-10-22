From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] libretro.opera: 0-unstable-2026-08-21 -> 0-unstable-2026-10-12
Date: Thu, 22 Oct 2026 11:21:07 +0000
Message-ID: <577289.patch.0fc32e636115@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/0fc32e636115e5231c1c31f991e03db9dc8678db
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/opera.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/opera.nix b/pkgs/by-name/li/libretroPackages/cores/opera.nix
index 5170847d3600..b438f4e54cbf 100644
--- a/pkgs/by-name/li/libretroPackages/cores/opera.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/opera.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "opera";
-  version = "0-unstable-2026-08-21";
+  version = "0-unstable-2026-10-12";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "opera-libretro";
-    rev = "a501a278d057b952d1ad6165549c59ab178ca497";
-    hash = "sha256-eDZ11SD6ZMeXfRZk24uIM/96t7bXVnSTzHmjRiSwuU0=";
+    rev = "684926fe2079ba12b59d99082291c0a8fe780c67";
+    hash = "sha256-c1z5bXKn+bcakhoN6u3pXbvLLjd7xHf4kIJl6ZoWJhE=";
   };
 
   makefile = "Makefile";
