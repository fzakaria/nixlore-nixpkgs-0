From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hut: 0.8.0 -> 0.9.0
Date: Sat, 17 Oct 2026 00:58:01 +0000
Message-ID: <575056.patch.d42ba2868fa3@nixpkgs.nixlore.dev>
In-Reply-To: <575056@nixpkgs.nixlore.dev>
References: <575056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575056/commits/d42ba2868fa36a81d83add339d6a096ae393bf3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hut/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hut/package.nix b/pkgs/by-name/hu/hut/package.nix
index bfcfdb1eedda..78d9970fe25a 100644
--- a/pkgs/by-name/hu/hut/package.nix
+++ b/pkgs/by-name/hu/hut/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "hut";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromSourcehut {
     owner = "~xenrox";
     repo = "hut";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dbFqc+zlUihf/gz4Oo3LtbOClDDDB/khlCbI9/UgD2E=";
+    hash = "sha256-hruD8JNscS3h3f+QrU9n1OH9AyfnHsOb9M3JZkNYbSQ=";
   };
 
-  vendorHash = "sha256-7N+Zn7tzEG3dGeqNWmY98XUUKV7Y6g8wFZcQP9wea/8=";
+  vendorHash = "sha256-zb1+7D6+9kKsFUNtvtO+sXMNNRPHSs6tpWTjtnSsjhI=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
