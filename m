From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throne: 1.4.2 -> 1.4.5
Date: Fri, 27 Nov 2026 01:21:36 +0000
Message-ID: <593935.patch.fde1e4f2d2e9@nixpkgs.nixlore.dev>
In-Reply-To: <593935@nixpkgs.nixlore.dev>
References: <593935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593935/commits/fde1e4f2d2e9e2b1538c3d923c22baf8444f95d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throne/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index 46be88a3e312..abbd4199c414 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throne";
-  version = "1.4.2";
+  version = "1.4.5";
 
   src = fetchFromGitHub {
     owner = "throneproj";
     repo = "Throne";
     tag = finalAttrs.version;
-    hash = "sha256-zB4j+w6GwHaQGPtqXlrc8rryj7fFYsI8U33/F+tJWls=";
+    hash = "sha256-IrRqwPgDcWIuK/uNo6ETdMuh8RNMr3uGKUtvon/wals=";
   };
 
   # NKR_ELEVATION_HINT contains spaces
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     # the main package has no tests, checkPhase would only rebuild all deps without -trimpath
     doCheck = false;
 
-    vendorHash = "sha256-SM4fRBxZQLmJXq2mVL2jlib65nlXn3kNW/o80WKdFIU=";
+    vendorHash = "sha256-Kl10PpfakRw9kxrrCXGfuwN8NogGLVPrSbO3lJMly7A=";
 
     nativeBuildInputs = [
       protobuf
