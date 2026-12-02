From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.freeintv: 0-unstable-2026-08-11 -> 0-unstable-2026-11-28
Date: Wed, 02 Dec 2026 08:30:47 +0000
Message-ID: <596481.patch.1d109136fe44@nixpkgs.nixlore.dev>
In-Reply-To: <596481@nixpkgs.nixlore.dev>
References: <596481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596481/commits/1d109136fe44b5916fcb182e59e0b026276c39bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/freeintv.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/freeintv.nix b/pkgs/by-name/li/libretroPackages/cores/freeintv.nix
index 259927ca5f88..74d1a719c8d3 100644
--- a/pkgs/by-name/li/libretroPackages/cores/freeintv.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/freeintv.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "freeintv";
-  version = "0-unstable-2026-08-11";
+  version = "0-unstable-2026-11-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "freeintv";
-    rev = "ef3e0fe322bec62a7f916c0bb0834c08c348d0b4";
-    hash = "sha256-VS0uB2afgDaZUww7iY9QcBJ+iA3haLQrjpNvhzFj1QA=";
+    rev = "23fdc03330c31dc7c866ef216a74baf25e4095e5";
+    hash = "sha256-k+u1ybQZtCjhsY3B2Rh3xVvge767QOUW9Xh+wZByr+E=";
   };
 
   makefile = "Makefile";
