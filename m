From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-psx: 0-unstable-2026-09-07 -> 0-unstable-2026-09-21
Date: Fri, 25 Sep 2026 17:36:58 +0000
Message-ID: <566912.patch.4df412ef08c4@nixpkgs.nixlore.dev>
In-Reply-To: <566912@nixpkgs.nixlore.dev>
References: <566912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566912/commits/4df412ef08c4bf533838bee6d866b0642707ab0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
index ffd783fcf768..709be100368c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-psx" + lib.optionalString withHw "-hw";
-  version = "0-unstable-2026-09-07";
+  version = "0-unstable-2026-09-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-psx-libretro";
-    rev = "82d8e051d1c7741a18d930be90e458b48abaa9a1";
-    hash = "sha256-CtYOhTHnG5l5Pl67p2T5JDO7oV9qHYgBrnUBMYsh5Eo=";
+    rev = "5718ab9b829599687671503f11494ca6a0049c57";
+    hash = "sha256-hQIunB67o2XoKpNB8CQT8MNuKhaA/mLpY0JF/zC2v4Q=";
   };
 
   extraBuildInputs = lib.optionals withHw [
