From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fasm: 1.73.32 -> 1.73.34
Date: Sun, 28 Dec 2025 16:51:36 +0000
Message-ID: <474841.patch.90a265b5d0f9@nixpkgs.nixlore.dev>
In-Reply-To: <474841@nixpkgs.nixlore.dev>
References: <474841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474841/commits/90a265b5d0f93615978334ea1e36d1d3d21c056e
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Angel J <78835633+iamanaws@users.noreply.github.com>
---
 pkgs/development/compilers/fasm/bin.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/fasm/bin.nix b/pkgs/development/compilers/fasm/bin.nix
index 2d33d126edad..1428eb91179f 100644
--- a/pkgs/development/compilers/fasm/bin.nix
+++ b/pkgs/development/compilers/fasm/bin.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fasm-bin";
-  version = "1.73.32";
+  version = "1.73.34";
 
   src = fetchurl {
     url = "https://flatassembler.net/fasm-${finalAttrs.version}.tgz";
-    hash = "sha256-WVXL4UNWXa9e7K3MSS0CXK3lczgog9V4XUoYChvvym8=";
+    hash = "sha256-CAlGTsfvpDRWsHh9UysgBorjX+mygEWjFeRaznyDszw=";
   };
 
   installPhase = ''
@@ -23,7 +23,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "x86(-64) macro assembler to binary, MZ, PE, COFF, and ELF";
-    homepage = "https://flatassembler.net/download.php";
+    homepage = "https://flatassembler.net/";
+    downloadPage = "https://flatassembler.net/download.php";
     license = lib.licenses.bsd2;
     mainProgram = "fasm";
     maintainers = [ lib.maintainers.iamanaws ];
