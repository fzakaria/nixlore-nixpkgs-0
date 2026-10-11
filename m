From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.neocd: 0-unstable-2026-08-30 -> 0-unstable-2026-10-03
Date: Sun, 11 Oct 2026 21:00:22 +0000
Message-ID: <572963.patch.5e3190ddbf91@nixpkgs.nixlore.dev>
In-Reply-To: <572963@nixpkgs.nixlore.dev>
References: <572963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572963/commits/5e3190ddbf91bd9a8768c97323f4489357232f9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/neocd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/neocd.nix b/pkgs/by-name/li/libretroPackages/cores/neocd.nix
index cdaa4e2802a6..ee9615ec320d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/neocd.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/neocd.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "neocd";
-  version = "0-unstable-2026-08-30";
+  version = "0-unstable-2026-10-03";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "neocd_libretro";
-    rev = "3118c6901787e863e80e79170d02d47657b3b0ab";
-    hash = "sha256-PGGQexuQDNYgfVghNxR9pd8FEauimm6rxCSn2ylvY18=";
+    rev = "b1e04c738cb48a1dae0574b8877f6a116d270ca1";
+    hash = "sha256-z8bSy5FhfHIIS1wX4cGcnDesTUYlmvEvXdfZPoFQnYw=";
   };
 
   makefile = "Makefile";
