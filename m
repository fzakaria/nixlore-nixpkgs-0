From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fmsx: 0-unstable-2026-06-04 -> 0-unstable-2026-09-06
Date: Sun, 06 Sep 2026 19:02:33 +0000
Message-ID: <560646.patch.5d52a26a0292@nixpkgs.nixlore.dev>
In-Reply-To: <560646@nixpkgs.nixlore.dev>
References: <560646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560646/commits/5d52a26a02922c83a9df74a6477f68b26d314201
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fmsx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fmsx.nix b/pkgs/by-name/li/libretroPackages/cores/fmsx.nix
index 4a08a3779c51..8c4ab1cd4aae 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fmsx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fmsx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fmsx";
-  version = "0-unstable-2026-06-04";
+  version = "0-unstable-2026-09-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fmsx-libretro";
-    rev = "f013e213458e06d9df718e4bc4b09d46f88aa899";
-    hash = "sha256-+SItMLIY2tgFdXm2wtJdbPaKWhNJH41Mh9329Ln2Pyk=";
+    rev = "ee14f0df43765e399ca018ad2c2b3eaaf96785e7";
+    hash = "sha256-EKGFUo+AmS2sho9FDWD5Pxa/SWeBVrAK/5jqWsMfSrk=";
   };
 
   makefile = "Makefile";
