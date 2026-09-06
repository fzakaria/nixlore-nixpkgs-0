From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gambatte: 0-unstable-2026-08-14 -> 0-unstable-2026-08-21
Date: Sun, 06 Sep 2026 17:41:05 +0000
Message-ID: <560618.patch.af87f7f1df04@nixpkgs.nixlore.dev>
In-Reply-To: <560618@nixpkgs.nixlore.dev>
References: <560618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560618/commits/af87f7f1df04725921129aa9caf0b8cfaeb18254
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gambatte.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
index 67b50f6f8f15..22ab2b6ea3a7 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gambatte";
-  version = "0-unstable-2026-08-14";
+  version = "0-unstable-2026-08-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gambatte-libretro";
-    rev = "6a7c009273dba8d0607d60ac90634dea11d45343";
-    hash = "sha256-tkEl+APyBw6mIlyzaOAsHSEg0xABl0cW/1lkgUocKJQ=";
+    rev = "d9d6cd06382d1ced30de34d56d3609452323dab1";
+    hash = "sha256-9+llRkHhmaIeExUigY7/Ed+/hBshU+Qda5ykxoXLT+w=";
   };
 
   meta = {
