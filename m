From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-psx: 0-unstable-2026-09-02 -> 0-unstable-2026-09-07
Date: Tue, 15 Sep 2026 02:53:24 +0000
Message-ID: <563417.patch.c768c1691110@nixpkgs.nixlore.dev>
In-Reply-To: <563417@nixpkgs.nixlore.dev>
References: <563417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563417/commits/c768c169111091dfecd8e8b06746b95e5381b8e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
index c94f5199e1c0..ffd783fcf768 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-psx" + lib.optionalString withHw "-hw";
-  version = "0-unstable-2026-09-02";
+  version = "0-unstable-2026-09-07";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-psx-libretro";
-    rev = "b4bca9f868176b157f021add3a96991aca12cb4d";
-    hash = "sha256-gGyOAJw7yjMYZdR5I2ui84TZKgChVS3513mMF+xIZlA=";
+    rev = "82d8e051d1c7741a18d930be90e458b48abaa9a1";
+    hash = "sha256-CtYOhTHnG5l5Pl67p2T5JDO7oV9qHYgBrnUBMYsh5Eo=";
   };
 
   extraBuildInputs = lib.optionals withHw [
