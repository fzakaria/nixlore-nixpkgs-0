From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aapt: 8.4.1-11315950 -> 8.13.2-14304508
Date: Tue, 06 Jan 2026 14:07:57 +0000
Message-ID: <477446.patch.9b2d30d5c8bb@nixpkgs.nixlore.dev>
In-Reply-To: <477446@nixpkgs.nixlore.dev>
References: <477446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477446/commits/9b2d30d5c8bbc6c3f871946b5ef93b2ee054d32c
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aapt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aa/aapt/package.nix b/pkgs/by-name/aa/aapt/package.nix
index c7767eebe559..e0e6e58a32a2 100644
--- a/pkgs/by-name/aa/aapt/package.nix
+++ b/pkgs/by-name/aa/aapt/package.nix
@@ -8,7 +8,7 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "aapt";
-  version = "8.4.1-11315950";
+  version = "8.13.2-14304508";
 
   src =
     let
@@ -16,12 +16,12 @@ stdenvNoCC.mkDerivation rec {
         if stdenvNoCC.hostPlatform.isLinux then
           {
             url = "https://dl.google.com/android/maven2/com/android/tools/build/aapt2/${version}/aapt2-${version}-linux.jar";
-            hash = "sha256-eSQaZrRtb5aCG320hrXAL256fxa/oMhBC4hcTA1KRxs=";
+            hash = "sha256-eiNY58ueDpcyKvAteRuKFVr3r22kOhwSADkaH3CRwKw=";
           }
         else if stdenvNoCC.hostPlatform.isDarwin then
           {
             url = "https://dl.google.com/android/maven2/com/android/tools/build/aapt2/${version}/aapt2-${version}-osx.jar";
-            hash = "sha256-LUihNjase79JbUkHDb10A5d6pJ+VXDVfv7m09hkL8kY=";
+            hash = "sha256-RI/S2oXMSvipALRfeRTsiXUh130/b8iP+EO0yltd7x0=";
           }
         else
           throw "Unsupport platform: ${stdenvNoCC.system}";
