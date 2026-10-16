From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.puae: 0-unstable-2026-09-06 -> 0-unstable-2026-10-07
Date: Fri, 16 Oct 2026 05:55:05 +0000
Message-ID: <574716.patch.82a93db48f3a@nixpkgs.nixlore.dev>
In-Reply-To: <574716@nixpkgs.nixlore.dev>
References: <574716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574716/commits/82a93db48f3abc48f16aaf135480cfd30cb51dcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/puae.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/puae.nix b/pkgs/by-name/li/libretroPackages/cores/puae.nix
index 37eba1b75778..b20b31c14119 100644
--- a/pkgs/by-name/li/libretroPackages/cores/puae.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/puae.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "puae";
-  version = "0-unstable-2026-09-06";
+  version = "0-unstable-2026-10-07";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-uae";
-    rev = "6536174a80d74e6c325aaa5390ff091fac8761d0";
-    hash = "sha256-jewi3fnEDyUsNxCBns4Gp+3JrWsd5xp2lHxT69caBiU=";
+    rev = "7387937066b1b693816c3b4e2b7a0c601d41363d";
+    hash = "sha256-cU8J5/av8H7cGKmIx09w1yHPGkX01CEF9CNBWFCn6wI=";
   };
 
   makefile = "Makefile";
