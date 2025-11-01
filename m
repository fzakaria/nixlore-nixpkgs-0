From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] driftnet: 1.5.0 -> 1.6.0
Date: Sat, 01 Nov 2025 00:53:04 +0000
Message-ID: <457404.patch.a616813a9a15@nixpkgs.nixlore.dev>
In-Reply-To: <457404@nixpkgs.nixlore.dev>
References: <457404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457404/commits/a616813a9a1593ff94252e416e3ff8815d122158
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/driftnet/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dr/driftnet/package.nix b/pkgs/by-name/dr/driftnet/package.nix
index 5d5d3c54c250..7c7fdb19d060 100644
--- a/pkgs/by-name/dr/driftnet/package.nix
+++ b/pkgs/by-name/dr/driftnet/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   giflib,
   glib,
-  gtk2-x11,
+  gtk3,
   libjpeg,
   libpcap,
   libpng,
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "driftnet";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "deiv";
     repo = "driftnet";
     tag = "v${version}";
-    hash = "sha256-lMn60vtOMPs1Tr+SnAOUZDrNIO7gEXdHpizjXiEkkoM=";
+    hash = "sha256-f7EPC/n3CyxVOXC6j43Nnwkgu/aDVst8lQpzfgegDsI=";
   };
 
   enableParallelBuilding = true;
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     cairo
     giflib
     glib
-    gtk2-x11
+    gtk3
     libjpeg
     libpcap
     libpng
