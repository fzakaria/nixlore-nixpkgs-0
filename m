From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legends-of-equestria: 2025.06.002 -> 2026.03.001
Date: Sat, 07 Nov 2026 23:40:25 +0000
Message-ID: <584741.patch.8018b63f1610@nixpkgs.nixlore.dev>
In-Reply-To: <584741@nixpkgs.nixlore.dev>
References: <584741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584741/commits/8018b63f16108b4dcde56dd65af00b79b36379d2
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/le/legends-of-equestria/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index f187814b4a4c..0b7562473a3c 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -44,17 +44,17 @@
 
 let
   pname = "legends-of-equestria";
-  version = "2025.06.002";
+  version = "2026.03.001";
   description = "Free-to-play MMORPG";
 
   srcOptions = {
     x86_64-linux = {
-      url = "https://mega.nz/file/QmBXXDiC#XoG19N2_uBIHVKDNId5mE4cod9q29iPkYOfGDgAX_Oo";
-      outputHash = "IdcowkU2k2grg133jTf3EOENATCCige64BMYXtFupRE=";
+      url = "https://mega.nz/file/oup1jboB#VGv-EmYKCPZupB8HkWHZA5ks62U6bGndWfen7XNHCQk";
+      outputHash = "q2nrNZKhs8CblZUYbLqBLfglLvb0xntjmTEz0qON184=";
     };
     aarch64-darwin = {
-      url = "https://mega.nz/file/xr4AHIrb#pD5wDIiYys2my4_59UWiYoqBpdyUQHf_CalPZe7hpME";
-      outputHash = "PpDUFnobznB5FHYSF+m9S3RcNIdi7eWyxxDHRdS+zlY=";
+      url = "https://mega.nz/file/ZywXjbQB#47Zdevfo1kiLalnjbmLqV5QyIX22gLCOME9Tytmj1NY";
+      outputHash = "74jyiGReVs4Y8JdtJcMDHSw730eKl8BfzpYqQ7+11K4=";
     };
   };
 
@@ -113,6 +113,11 @@ stdenv.mkDerivation {
         unzip -d $out $dest/*.zip
       '';
 
+  sourceRoot = "mega-loe/LoE_${if stdenv.hostPlatform.isLinux then "Linux" else "Mac"}_${version}";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   dontBuild = true;
   buildInputs = [
     libgcc
