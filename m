From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carps-cups: fix version, homepage, license
Date: Tue, 28 Jul 2026 20:45:14 +0000
Message-ID: <546820.patch.c3fc4284dbb9@nixpkgs.nixlore.dev>
In-Reply-To: <546820@nixpkgs.nixlore.dev>
References: <546820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546820/commits/c3fc4284dbb926a2d61546f8a88e0db5adcae8a1
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carps-cups/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/carps-cups/package.nix b/pkgs/by-name/ca/carps-cups/package.nix
index efed07a5e156..6b27271c275e 100644
--- a/pkgs/by-name/ca/carps-cups/package.nix
+++ b/pkgs/by-name/ca/carps-cups/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "carps-cups";
-  version = "unstable-2018-03-05";
+  version = "0-unstable-2018-03-05";
 
   src = fetchFromGitHub {
     owner = "ondrej-zary";
@@ -35,8 +35,8 @@ stdenv.mkDerivation {
 
   meta = {
     description = "CUPS Linux drivers for Canon printers";
-    homepage = "https://www.canon.com/";
-    license = lib.licenses.gpl3Plus;
+    homepage = "https://github.com/ondrej-zary/carps-cups";
+    license = lib.licenses.gpl3Only;
     broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       ewok
