From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.puae: 0-unstable-2026-09-01 -> 0-unstable-2026-09-06
Date: Mon, 14 Sep 2026 10:04:59 +0000
Message-ID: <563158.patch.2b1a615de569@nixpkgs.nixlore.dev>
In-Reply-To: <563158@nixpkgs.nixlore.dev>
References: <563158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563158/commits/2b1a615de569a6e517ec668f0b5f22f1977602bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/puae.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/puae.nix b/pkgs/by-name/li/libretroPackages/cores/puae.nix
index bbaa5c331a3f..37eba1b75778 100644
--- a/pkgs/by-name/li/libretroPackages/cores/puae.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/puae.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "puae";
-  version = "0-unstable-2026-09-01";
+  version = "0-unstable-2026-09-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-uae";
-    rev = "bc0c2b0ec64b81e368fa253f029e31247aeb66ac";
-    hash = "sha256-ExD4yQGc962HacOyok7L47KkpX3FjbXSjELOX6ti//g=";
+    rev = "6536174a80d74e6c325aaa5390ff091fac8761d0";
+    hash = "sha256-jewi3fnEDyUsNxCBns4Gp+3JrWsd5xp2lHxT69caBiU=";
   };
 
   makefile = "Makefile";
