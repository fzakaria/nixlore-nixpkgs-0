From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throne: 1.4.5 -> 1.4.6
Date: Mon, 07 Dec 2026 03:01:05 +0000
Message-ID: <598568.patch.e409435552ee@nixpkgs.nixlore.dev>
In-Reply-To: <598568@nixpkgs.nixlore.dev>
References: <598568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598568/commits/e409435552eeeabdefe83b8fba4d2d0be9a55d4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throne/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index abbd4199c414..ff3bce8a1c2a 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throne";
-  version = "1.4.5";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "throneproj";
     repo = "Throne";
     tag = finalAttrs.version;
-    hash = "sha256-IrRqwPgDcWIuK/uNo6ETdMuh8RNMr3uGKUtvon/wals=";
+    hash = "sha256-lLGVMRjVBwutjhV21X419ewYOh/RmMlgfOqRrbcitkY=";
   };
 
   # NKR_ELEVATION_HINT contains spaces
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     # the main package has no tests, checkPhase would only rebuild all deps without -trimpath
     doCheck = false;
 
-    vendorHash = "sha256-Kl10PpfakRw9kxrrCXGfuwN8NogGLVPrSbO3lJMly7A=";
+    vendorHash = "sha256-s4GCxdqrkxTrzmh+mbnO0Wwhiu7e5YIa9NEkF8g2HqA=";
 
     nativeBuildInputs = [
       protobuf
