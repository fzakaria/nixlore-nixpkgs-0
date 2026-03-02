From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] perlPackages.MathInt64: 0.54 -> 0.57
Date: Mon, 02 Mar 2026 09:01:23 +0000
Message-ID: <495754.patch.9f4d3bcf8cb6@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/9f4d3bcf8cb68c32653b8e32ec433d974a9c7412
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 22be693091de..66662382194e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21244,10 +21244,10 @@ with self;
 
   MathInt64 = buildPerlPackage {
     pname = "Math-Int64";
-    version = "0.54";
+    version = "0.57";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SA/SALVA/Math-Int64-0.54.tar.gz";
-      hash = "sha256-3PxR5phDfqa5zv4CdiFcVs22p/hePiSitrQYnxlg01E=";
+      url = "mirror://cpan/authors/id/S/SA/SALVA/Math-Int64-0.57.tar.gz";
+      hash = "sha256-EsYBEcHPzrJXrCzMWy4XIYee+gmhsKc+iDavyhB6fXU=";
     };
     meta = {
       description = "Manipulate 64 bits integers in Perl";
