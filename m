From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.melonds: 0-unstable-2026-07-19 -> 0-unstable-2026-11-15
Date: Mon, 16 Nov 2026 19:15:28 +0000
Message-ID: <589128.patch.a572e9662395@nixpkgs.nixlore.dev>
In-Reply-To: <589128@nixpkgs.nixlore.dev>
References: <589128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589128/commits/a572e9662395d2de029192add9a8c888c031a42c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/melonds.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/melonds.nix b/pkgs/by-name/li/libretroPackages/cores/melonds.nix
index b4e425270b5a..0bf97c4c926a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/melonds.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/melonds.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore {
   core = "melonds";
-  version = "0-unstable-2026-07-19";
+  version = "0-unstable-2026-11-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "melonds";
-    rev = "66b5d2634cd0a79030562811e6e05f5532f800ba";
-    hash = "sha256-nQvnXoB8UeaSr6QfYwn18Y18KyLyWvcv/Q3L3SHvaNU=";
+    rev = "4081e8358e66f1ea11879560be6b813dfeaab75a";
+    hash = "sha256-vFupodrFooyB0BKPOF3rt9fYCiARt9PJtojVRNb4GdQ=";
   };
 
   extraBuildInputs = [
