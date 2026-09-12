From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.bsnes-mercury: 0-unstable-2026-08-23 -> 0-unstable-2026-09-04
Date: Sat, 12 Sep 2026 19:32:29 +0000
Message-ID: <562672.patch.7ee213175e5a@nixpkgs.nixlore.dev>
In-Reply-To: <562672@nixpkgs.nixlore.dev>
References: <562672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562672/commits/7ee213175e5a1f176ef22d3786746fa0c30abbee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/bsnes-mercury.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/bsnes-mercury.nix b/pkgs/by-name/li/libretroPackages/cores/bsnes-mercury.nix
index 2c310b79a23e..c64beb91faa8 100644
--- a/pkgs/by-name/li/libretroPackages/cores/bsnes-mercury.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/bsnes-mercury.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "bsnes-mercury-${withProfile}";
-  version = "0-unstable-2026-08-23";
+  version = "0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "bsnes-mercury";
-    rev = "ea22363fb0c1ebe92e7a70cdf55e9bb43f9207be";
-    hash = "sha256-3b0EKkoq5NWbHQbltb6RvMJ7cfdPSTm1GcLPjl139hs=";
+    rev = "79d7f9de218b6ffa65a80bbdc5828532bc239232";
+    hash = "sha256-MhhAE1K75FNLR4W8eIG7jmmImhU+JEMQVuAcgfzHUD8=";
   };
 
   makefile = "Makefile";
