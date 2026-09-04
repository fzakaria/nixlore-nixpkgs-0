From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.bsnes: 0-unstable-2026-08-12 -> 0-unstable-2026-09-04
Date: Fri, 04 Sep 2026 18:29:54 +0000
Message-ID: <559973.patch.5f0f172d69bf@nixpkgs.nixlore.dev>
In-Reply-To: <559973@nixpkgs.nixlore.dev>
References: <559973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559973/commits/5f0f172d69bf01c3ce001f77f709a2df0cde76c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/bsnes.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/bsnes.nix b/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
index 8756d253dccc..f14533519315 100644
--- a/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "bsnes";
-  version = "0-unstable-2026-08-12";
+  version = "0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "bsnes-libretro";
-    rev = "6d19eef5835a792e241e33194b4c1e9b75405b88";
-    hash = "sha256-zR0ZDmASY/KTTce9bbbyKV6LmWEGY668eZlCC/nrg/g=";
+    rev = "260f5234410d0899f8446882c63d17f891b686e0";
+    hash = "sha256-4wRwgH5JqhI+5U2E0VJbGxeOGoVu4w8szoocWpUDsaI=";
   };
 
   makefile = "Makefile";
