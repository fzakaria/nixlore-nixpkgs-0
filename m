From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.opera: 0-unstable-2026-08-04 -> 0-unstable-2026-08-21
Date: Tue, 08 Sep 2026 23:32:12 +0000
Message-ID: <561455.patch.c65ae00467d5@nixpkgs.nixlore.dev>
In-Reply-To: <561455@nixpkgs.nixlore.dev>
References: <561455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561455/commits/c65ae00467d5696a06fc9563edbb91cc78fba286
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/opera.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/opera.nix b/pkgs/by-name/li/libretroPackages/cores/opera.nix
index 30ad06509fb1..5170847d3600 100644
--- a/pkgs/by-name/li/libretroPackages/cores/opera.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/opera.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "opera";
-  version = "0-unstable-2026-08-04";
+  version = "0-unstable-2026-08-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "opera-libretro";
-    rev = "636a8dd6340bce7073168ddefd29841fc5e2d213";
-    hash = "sha256-s2pZ66rLt5aRPpl3J5ZeoGP2sibW7/PYO/ZnjeLjHV8=";
+    rev = "a501a278d057b952d1ad6165549c59ab178ca497";
+    hash = "sha256-eDZ11SD6ZMeXfRZk24uIM/96t7bXVnSTzHmjRiSwuU0=";
   };
 
   makefile = "Makefile";
