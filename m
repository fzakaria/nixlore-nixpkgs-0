From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amiberry: 8.3.0 -> 8.4.2
Date: Mon, 12 Oct 2026 00:38:31 +0000
Message-ID: <573029.patch.0be9e407f720@nixpkgs.nixlore.dev>
In-Reply-To: <573029@nixpkgs.nixlore.dev>
References: <573029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573029/commits/0be9e407f720370bac3f6121246b5e6fa4e446e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amiberry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
index 7051a3b72c19..18aac1e3350b 100644
--- a/pkgs/by-name/am/amiberry/package.nix
+++ b/pkgs/by-name/am/amiberry/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amiberry";
-  version = "8.3.0";
+  version = "8.4.2";
 
   src = fetchFromGitHub {
     owner = "BlitterStudio";
     repo = "amiberry";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8kkI+xINpV58riZxwJOycy0sJ0lmcMc5OFLOUkSrKiE=";
+    hash = "sha256-LZp2cKYzaWjCVMzbdAAWFKseYEq9AXEEVCm9YM1O9Kg=";
   };
 
   nativeBuildInputs = [
