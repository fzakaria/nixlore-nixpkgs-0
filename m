From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-wallpaperengine: 0.0.1-unstable-2026-06-09 -> 0.0.1-unstable-2026-10-30
Date: Sat, 07 Nov 2026 03:42:47 +0000
Message-ID: <584259.patch.ce8ad4485908@nixpkgs.nixlore.dev>
In-Reply-To: <584259@nixpkgs.nixlore.dev>
References: <584259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584259/commits/ce8ad448590857dfb45a4fd7f11b632a114038bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-wallpaperengine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
index eb899fee9a2c..3b178e06808c 100644
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ b/pkgs/by-name/li/linux-wallpaperengine/package.nix
@@ -54,14 +54,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "linux-wallpaperengine";
-  version = "0.0.1-unstable-2026-06-09";
+  version = "0.0.1-unstable-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "Almamu";
     repo = "linux-wallpaperengine";
-    rev = "b016d7d1fdcf4e5fd2f9c9fa420a8aaa07fee02d";
+    rev = "a0ddce586e9ff12e9d31ca6b103f6036cc1b68fe";
     fetchSubmodules = true;
-    hash = "sha256-ExWAYdSFW5plPuS3/jxTPMXIly6zVb5GojE3e37imZM=";
+    hash = "sha256-4m+YUvVCN3VzL4/338qW/o4k0la0IJeAUCefHRkHHJk=";
   };
 
   nativeBuildInputs = [
