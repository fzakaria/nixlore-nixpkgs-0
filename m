From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl-impersonate: 1.4.3 -> 1.5.1
Date: Mon, 16 Feb 2026 16:01:47 +0000
Message-ID: <491089.patch.3578f39a9235@nixpkgs.nixlore.dev>
In-Reply-To: <491089@nixpkgs.nixlore.dev>
References: <491089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491089/commits/3578f39a923557bb84f3f9a73a8518ce87880601
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curl-impersonate/deps.nix    | 12 ++++++------
 pkgs/by-name/cu/curl-impersonate/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cu/curl-impersonate/deps.nix b/pkgs/by-name/cu/curl-impersonate/deps.nix
index d5bed7a49b20..8e5a7b54197d 100644
--- a/pkgs/by-name/cu/curl-impersonate/deps.nix
+++ b/pkgs/by-name/cu/curl-impersonate/deps.nix
@@ -22,14 +22,14 @@
     hash = "sha256-YHsXRVTSKoKLxTLR1zT+D3KbXV7SB/LxLpamLoPynFU=";
   };
 
-  "ngtcp2-1.11.0.tar.bz2" = fetchurl {
-    url = "https://github.com/ngtcp2/ngtcp2/releases/download/v1.11.0/ngtcp2-1.11.0.tar.bz2";
-    hash = "sha256-122s6G/Docj84codTLsf3pu6k81fKGEdVbypukPjF7w=";
+  "ngtcp2-1.20.0.tar.bz2" = fetchurl {
+    url = "https://github.com/ngtcp2/ngtcp2/releases/download/v1.20.0/ngtcp2-1.20.0.tar.bz2";
+    hash = "sha256-hx7JethoA88xKQGww5Ow7nAWPiWofJsolNEjQ0HOTpc=";
   };
 
-  "nghttp3-1.9.0.tar.bz2" = fetchurl {
-    url = "https://github.com/ngtcp2/nghttp3/releases/download/v1.9.0/nghttp3-1.9.0.tar.bz2";
-    hash = "sha256-TTCmjxfnKhOStghdr6qfxzLaHX0m7sVUuyFnCDMvzxo=";
+  "nghttp3-1.15.0.tar.bz2" = fetchurl {
+    url = "https://github.com/ngtcp2/nghttp3/releases/download/v1.15.0/nghttp3-1.15.0.tar.bz2";
+    hash = "sha256-xsSRpSgEgUCY5EZjDm78RZr8DT2nlS/+bL3As/mbK2I=";
   };
 
   "zlib-1.3.1.tar.gz" = fetchurl {
diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
index 9ff6df7795e8..f5282fbcb896 100644
--- a/pkgs/by-name/cu/curl-impersonate/package.nix
+++ b/pkgs/by-name/cu/curl-impersonate/package.nix
@@ -27,7 +27,7 @@
 }:
 stdenv.mkDerivation rec {
   pname = "curl-impersonate";
-  version = "1.4.3";
+  version = "1.5.1";
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     owner = "lexiforest";
     repo = "curl-impersonate";
     tag = "v${version}";
-    hash = "sha256-HMJqc7eoV8+Dn19mOfWaQsNYtWmFDSYNIJOrWGUlGBw=";
+    hash = "sha256-8zfHsV08wa+2NInhRT3/ihAVhyBMoRC7K0Rdmehr+xM=";
   };
 
   # Disable blanket -Werror to fix build on `gcc-13` related to minor
