From: "V3RM1N" <mail@v3rm1n.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stoat-desktop: 1.1.12 -> 1.3.0
Date: Wed, 18 Feb 2026 10:24:12 +0000
Message-ID: <491721.patch.a42cf0e722fd@nixpkgs.nixlore.dev>
In-Reply-To: <491721@nixpkgs.nixlore.dev>
References: <491721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491721/commits/a42cf0e722fd9843fa6fcdac15733b9b3d1cd07c
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stoat-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
index 7fafd0cf3132..2040b2b3899e 100644
--- a/pkgs/by-name/st/stoat-desktop/package.nix
+++ b/pkgs/by-name/st/stoat-desktop/package.nix
@@ -12,11 +12,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "stoat-desktop";
-  version = "1.1.12";
+  version = "1.3.0";
 
   src = fetchzip {
     url = "https://github.com/stoatchat/for-desktop/releases/download/v${version}/Stoat-linux-x64-${version}.zip";
-    hash = "sha256-S3uJ4ADzDgrpKVxBdEpz73Q6bqOakzk9bObaoRZopbM=";
+    hash = "sha256-Ny685m0yNMBPPnM+cmBY0Flj5UyY2aw867qUqqLOJZk=";
     stripRoot = false;
   };
 
@@ -52,8 +52,8 @@ stdenvNoCC.mkDerivation rec {
     mkdir -p "$out/share/icons/hicolor/scalable/apps"
     install -m644 ${
       fetchurl {
-        url = "https://raw.githubusercontent.com/stoatchat/assets/628eb2f8255c215148007f4227d2e0d5d1a67582/desktop/icon.svg";
-        hash = "sha256-EMDwnAtfTZqhw8hMGTbMjZUrnVkP+2HkyHlSy6pZmik=";
+        url = "https://raw.githubusercontent.com/stoatchat/assets/bd432f2298901a8566a092636eef0c35a3a80fbc/desktop/icon.svg";
+        hash = "sha256-p9q8izmvFHhbDDUki394l2ZZ0a2hVW+zcuvZzKB7FOA=";
       }
     } "$out/share/icons/hicolor/scalable/apps/stoat-desktop.svg"
 
