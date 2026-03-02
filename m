From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] perlPackages.Imager: 1.025 -> 1.029
Date: Mon, 02 Mar 2026 09:00:46 +0000
Message-ID: <495754.patch.107a071b55fa@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/107a071b55faff2c470908af94b1bdada6c7f59f
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 17f2f8fb442f..569cdff2df52 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17416,14 +17416,14 @@ with self;
 
   Imager = buildPerlPackage {
     pname = "Imager";
-    version = "1.025";
+    version = "1.029";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TONYC/Imager-1.025.tar.gz";
-      hash = "sha256-TwJ1y7HgEdfz/sYE3GtgwaxvAt78KYs9A31ur3vqcFg=";
+      url = "mirror://cpan/authors/id/T/TO/TONYC/Imager-1.029.tar.gz";
+      hash = "sha256-/4mps2s44kVjxTjvN5LT//3Es4l4Ziw5Tlk+rRypKIc=";
     };
     buildInputs = [
-      pkgs.freetype
       pkgs.fontconfig
+      pkgs.freetype
       pkgs.libjpeg
       pkgs.libpng
     ];
