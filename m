From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce-fast: 0-unstable-2026-09-18 -> 0-unstable-2026-09-25
Date: Fri, 02 Oct 2026 06:07:42 +0000
Message-ID: <569310.patch.64be0fa6a84b@nixpkgs.nixlore.dev>
In-Reply-To: <569310@nixpkgs.nixlore.dev>
References: <569310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569310/commits/64be0fa6a84bfe07f3ec742926c346a70b0bc8f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
index 2308db9dfd84..296747e041d7 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce-fast";
-  version = "0-unstable-2026-09-18";
+  version = "0-unstable-2026-09-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-fast-libretro";
-    rev = "076a24e1b10f76f3a7a8e849d25fab89f81ce1e9";
-    hash = "sha256-fWXnh++ZM7+DglB1+X4LBpWek4+PEUmxCG7BAsTE9zQ=";
+    rev = "1c693c630121366f0b819d785762f1ce5b3a68d0";
+    hash = "sha256-nqGNsytO+L7JVBP+6DzxIsO3XDPGCiZmfO5VXco1urI=";
   };
 
   makefile = "Makefile";
