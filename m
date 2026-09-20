From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fw-ectool: fix src and homepage
Date: Sun, 20 Sep 2026 23:16:22 +0000
Message-ID: <565370.patch.265a87c26a56@nixpkgs.nixlore.dev>
In-Reply-To: <565370@nixpkgs.nixlore.dev>
References: <565370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565370/commits/265a87c26a564f178bfb896e9b90c0d545999c42
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fw-ectool/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fw/fw-ectool/package.nix b/pkgs/by-name/fw/fw-ectool/package.nix
index 7857fe8bc571..e528e26dfff4 100644
--- a/pkgs/by-name/fw/fw-ectool/package.nix
+++ b/pkgs/by-name/fw/fw-ectool/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitLab,
+  fetchFromGitHub,
   cmake,
   pkg-config,
   libusb1,
@@ -12,8 +12,7 @@ stdenv.mkDerivation {
   pname = "fw-ectool";
   version = "0-unstable-2024-04-23";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.howett.net";
+  src = fetchFromGitHub {
     owner = "DHowett";
     repo = "ectool";
     rev = "abdd574ebe3640047988cb928bb6789a15dd1390";
@@ -44,7 +43,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "EC-Tool adjusted for usage with framework embedded controller";
-    homepage = "https://gitlab.howett.net/DHowett/ectool";
+    homepage = "https://github.com/DHowett/ectool";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.mkg20001 ];
     platforms = lib.platforms.linux;
