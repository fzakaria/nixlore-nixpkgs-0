From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_cosh:_0.4.1_=E2=86=92_0.4.2?=
Date: Tue, 17 Nov 2026 18:30:49 +0000
Message-ID: <589605.patch.fb05f2f5d920@nixpkgs.nixlore.dev>
In-Reply-To: <589605@nixpkgs.nixlore.dev>
References: <589605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589605/commits/fb05f2f5d9202db1356ec2eb401707bd41698a6b
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was expecting a cut release after the arg parsing merge, but it’s been
2 weeks & this is an important UX feature for actually _writing_ cosh
scripts.
---
 pkgs/by-name/co/cosh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
index a652efc2b1c9..105137693750 100644
--- a/pkgs/by-name/co/cosh/package.nix
+++ b/pkgs/by-name/co/cosh/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosh";
-  version = "0.4.1";
+  version = "0.4.2";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tomhrr";
     repo = "cosh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Yx+6tuaASCUrUcnq++JvkufH1DZB1gwnVtS2YVfEOuM=";
+    hash = "sha256-IGLLOBT+UxdB4PUVvnGGvLu4zh+rUdq6jdIQk+wFiQ4=";
   };
 
   cargoHash = "sha256-UeqgD7gQXllkIUXKTVtXi/NTBhRNNkHSesFECR+vbrs=";
