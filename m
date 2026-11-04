From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pd777: 0-unstable-2026-09-11 -> 0-unstable-2026-10-30
Date: Wed, 04 Nov 2026 13:08:36 +0000
Message-ID: <583184.patch.e2580792fe62@nixpkgs.nixlore.dev>
In-Reply-To: <583184@nixpkgs.nixlore.dev>
References: <583184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583184/commits/e2580792fe626372eaced018991a8e49a41d59bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pd777.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pd777.nix b/pkgs/by-name/li/libretroPackages/cores/pd777.nix
index 3aab5d3466fa..7fdd8f3a0215 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pd777.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pd777.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "pd777";
-  version = "0-unstable-2026-09-11";
+  version = "0-unstable-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "mittonk";
     repo = "PD777";
-    rev = "331af5f53cc0ffbab90f915681c8dfe3a4cda0a2";
-    hash = "sha256-ceRYCWPmReGCrFy09Akm1PT642pA5CQSaQcvLGDIJxI=";
+    rev = "13910d1cf8b139b7560fc61f7a2e0f6c95e407e5";
+    hash = "sha256-2cDQZ91Fy2qbp+hDnNv/uyIwt++885rSth6wj0L+6Ig=";
   };
 
   sourceRoot = "source/source/libretro";
