From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.prosystem: 0-unstable-2026-06-04 -> 0-unstable-2026-08-22
Date: Fri, 11 Sep 2026 00:17:44 +0000
Message-ID: <562042.patch.e73e0bce8118@nixpkgs.nixlore.dev>
In-Reply-To: <562042@nixpkgs.nixlore.dev>
References: <562042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562042/commits/e73e0bce811863d2dc4a09beb32fb4b2e0f36be7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/prosystem.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/prosystem.nix b/pkgs/by-name/li/libretroPackages/cores/prosystem.nix
index b3e11c217fe7..fbca0ac6a0b7 100644
--- a/pkgs/by-name/li/libretroPackages/cores/prosystem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/prosystem.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "prosystem";
-  version = "0-unstable-2026-06-04";
+  version = "0-unstable-2026-08-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "prosystem-libretro";
-    rev = "363b6dfbd3e240762e022c2b4897b4fe55722be3";
-    hash = "sha256-5KNxBCZq4BfBo5pF4tBzJNNyatrVQH4kmXmcyQcIPSY=";
+    rev = "8a88014287c7a01cd568067e5a557d0a2b2a051f";
+    hash = "sha256-xvfx/bypYiPal92v4m7xBRtnlKzYYtDXyRFebJpAVQQ=";
   };
 
   makefile = "Makefile";
