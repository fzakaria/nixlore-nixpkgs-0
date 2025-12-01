From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] microcode-intel: 20250812 -> 20251111
Date: Mon, 01 Dec 2025 13:43:51 +0000
Message-ID: <466816.patch.d5cb5bb3fa79@nixpkgs.nixlore.dev>
In-Reply-To: <466816@nixpkgs.nixlore.dev>
References: <466816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466816/commits/d5cb5bb3fa791fdaa97d29a047c6bce59f3a90dc
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 321e42ca579b2a38baeed2770f66ff3be1be2d18)
---
 pkgs/by-name/mi/microcode-intel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microcode-intel/package.nix b/pkgs/by-name/mi/microcode-intel/package.nix
index 815329857cfa..35eb33f77803 100644
--- a/pkgs/by-name/mi/microcode-intel/package.nix
+++ b/pkgs/by-name/mi/microcode-intel/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "microcode-intel";
-  version = "20250812";
+  version = "20251111";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "Intel-Linux-Processor-Microcode-Data-Files";
     rev = "microcode-${finalAttrs.version}";
-    hash = "sha256-FfHSAMu4cvJKOjufr5ZwYHHn8dYa77jR5Br65vGP5Y8=";
+    hash = "sha256-Gn3VKagfMtYbtkh70TlDmy0OBUUbsRiRxHkJtTGEVrY=";
   };
 
   nativeBuildInputs = [
