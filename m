From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dash: 0.5.13.5 -> 0.5.13.6
Date: Wed, 11 Nov 2026 13:09:27 +0000
Message-ID: <586709.patch.344c855301e9@nixpkgs.nixlore.dev>
In-Reply-To: <586709@nixpkgs.nixlore.dev>
References: <586709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586709/commits/344c855301e9891127a774f0ddf719f4930890c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dash/package.nix b/pkgs/by-name/da/dash/package.nix
index 916d5e54daa3..cb95121874e3 100644
--- a/pkgs/by-name/da/dash/package.nix
+++ b/pkgs/by-name/da/dash/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dash";
-  version = "0.5.13.5";
+  version = "0.5.13.6";
 
   src = fetchurl {
     url = "http://gondor.apana.org.au/~herbert/dash/files/dash-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QAkBAaKkkfE+kB09SOkEFPJmNGKLm//zX/VANjwien0=";
+    hash = "sha256-JqrEdvR2zvORxgDLBkQX2CpUZdj8fE/VYVjCduhlOME=";
   };
 
   strictDeps = true;
