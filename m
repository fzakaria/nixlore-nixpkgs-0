From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.opera: 0-unstable-2026-10-28 -> 0-unstable-2026-11-09
Date: Sun, 15 Nov 2026 02:45:57 +0000
Message-ID: <588450.patch.350409e76e86@nixpkgs.nixlore.dev>
In-Reply-To: <588450@nixpkgs.nixlore.dev>
References: <588450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588450/commits/350409e76e86110bbcd3778834e08691aba3f235
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/opera.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/opera.nix b/pkgs/by-name/li/libretroPackages/cores/opera.nix
index 29e699ac7cfb..bcf21dee0383 100644
--- a/pkgs/by-name/li/libretroPackages/cores/opera.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/opera.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "opera";
-  version = "0-unstable-2026-10-28";
+  version = "0-unstable-2026-11-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "opera-libretro";
-    rev = "54fe4f3754e9b69c83ff50b5def5d6c60fef06ce";
-    hash = "sha256-FpzDTvKN10FRHW32ds3/qRUhexk2nsGjyw0f8sbc+kE=";
+    rev = "595fd1db7d5bf0d3ca63d2292854d587ddcfa94b";
+    hash = "sha256-zC1ynUdY6y0eTBFEcm3AxGQoajU3/nFbjXp2FWyZjUU=";
   };
 
   makefile = "Makefile";
