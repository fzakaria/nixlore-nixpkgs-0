From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dl-librescore: 0.35.34 -> 0.35.40
Date: Sun, 29 Mar 2026 04:09:55 +0000
Message-ID: <504590.patch.771b7f009479@nixpkgs.nixlore.dev>
In-Reply-To: <504590@nixpkgs.nixlore.dev>
References: <504590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504590/commits/771b7f009479baad81635f456b36a1d83a008f4b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dl-librescore/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dl/dl-librescore/package.nix b/pkgs/by-name/dl/dl-librescore/package.nix
index 929e9f5d0f0e..f695244215ea 100644
--- a/pkgs/by-name/dl/dl-librescore/package.nix
+++ b/pkgs/by-name/dl/dl-librescore/package.nix
@@ -12,18 +12,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "dl-librescore";
-  version = "0.35.34";
+  version = "0.35.40";
 
   src = fetchFromGitHub {
     owner = "LibreScore";
     repo = "dl-librescore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IuHX4wFhilSK09WWNopHtkAfd9Mm2oo5M2m4KcRkCBE=";
+    hash = "sha256-jCwySndc3ZeEoKVA9Ne2PLStyM73hDPO1vaNeVShwQ0=";
   };
 
   nodejs = nodejs_22;
 
-  npmDepsHash = "sha256-jeo2z0Ha2nn0XHQqXBb2UWpvHXs+64Pz1ny0U8U6Ing=";
+  npmDepsHash = "sha256-8x1WuzIaxzaEgM9hu2cCtXr4GLCE6DHt3F7lvnbcMgk=";
   npmDepsFetcherVersion = 2;
 
   makeCacheWritable = true;
