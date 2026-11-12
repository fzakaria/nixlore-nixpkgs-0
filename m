From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mujs: added mirrors
Date: Thu, 12 Nov 2026 12:34:22 +0000
Message-ID: <587174.patch.70458922e56a@nixpkgs.nixlore.dev>
In-Reply-To: <587174@nixpkgs.nixlore.dev>
References: <587174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587174/commits/70458922e56a058cef00355860b90442eb27d6ca
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mujs/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mujs/package.nix b/pkgs/by-name/mu/mujs/package.nix
index e933ee95d8cc..102fec4bbbe5 100644
--- a/pkgs/by-name/mu/mujs/package.nix
+++ b/pkgs/by-name/mu/mujs/package.nix
@@ -12,7 +12,10 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.3.6";
 
   src = fetchurl {
-    url = "https://mujs.com/downloads/mujs-${finalAttrs.version}.tar.gz";
+    urls = [
+      "https://mujs.com/downloads/mujs-${finalAttrs.version}.tar.gz"
+      "https://mirror.sobukus.de/object/7b/88/7b88fd69954f0c9886587c020c149a4c-129253-1738334448/mujs-${finalAttrs.version}.tar.gz"
+    ];
     hash = "sha256-fPOl5iLP9BkD7/8DNFGPyUrwYyVnUsOLpGGKUZHkTxg=";
   };
 
