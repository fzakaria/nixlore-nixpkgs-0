From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gomuks-web: 26.11 -> 26.11.1
Date: Mon, 16 Nov 2026 20:32:57 +0000
Message-ID: <589161.patch.ef2c288d1252@nixpkgs.nixlore.dev>
In-Reply-To: <589161@nixpkgs.nixlore.dev>
References: <589161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589161/commits/ef2c288d12526085d5408505afa76cdd645062e7
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomuks-web/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
index d09909256887..0532ca06f9fa 100644
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ b/pkgs/by-name/go/gomuks-web/package.nix
@@ -11,17 +11,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomuks-web";
-  version = "26.11";
+  version = "26.11.1";
+  tag = "v0.2611.1";
 
   src = fetchFromGitHub {
     owner = "gomuks";
     repo = "gomuks";
-    tag = "v0.${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.0";
-    hash = "sha256-2SibQfjc/EaPsOK5k5dZvseqDxuVc3i+kOZsIFj5qJo=";
+    inherit (finalAttrs) tag;
+    hash = "sha256-ZW8syNxvEx02ytoWJWVu4jfLzGjUaUE98CKW40+EvUc=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-+Kn+ZiK+R8XB41BNhLM2qVhJD5rar6IVCtjqkxMQ0Ek=";
+  vendorHash = "sha256-ymC5YmC8eNlorZ1AWfduMG/gcU21KiesNP0JNEKtAbA=";
 
   nativeBuildInputs = [
     nodejs
@@ -50,7 +51,6 @@ buildGoModule (finalAttrs: {
   doCheck = false;
 
   tags = [
-    "goolm"
     "libheif"
     "sqlite_fts5"
   ];
