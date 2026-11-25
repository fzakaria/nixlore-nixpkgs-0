From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] samtools: 1.24 -> 1.25
Date: Wed, 25 Nov 2026 07:59:50 +0000
Message-ID: <592916.patch.d65e63610569@nixpkgs.nixlore.dev>
In-Reply-To: <592916@nixpkgs.nixlore.dev>
References: <592916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592916/commits/d65e636105696d1d2a004af961493a6fc4c49455
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samtools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/samtools/package.nix b/pkgs/by-name/sa/samtools/package.nix
index 64111624de5e..fe63362087fa 100644
--- a/pkgs/by-name/sa/samtools/package.nix
+++ b/pkgs/by-name/sa/samtools/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "samtools";
-  version = "1.24";
+  version = "1.25";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/samtools/samtools/releases/download/${finalAttrs.version}/samtools-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-ibKkQBI+6qQAOSzhc259YM6QQYQwJ9doGXU8WoJGv90=";
+    hash = "sha256-i70rPLRHlTFJp0qwsA4+xOiKeJonuDc6MfprWy3uArE=";
   };
 
   # tests require `bgzip` from the htslib package
