From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] perlPackages.IO: 1.51 -> 1.55
Date: Mon, 02 Mar 2026 09:00:37 +0000
Message-ID: <495754.patch.b35079fbe26d@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/b35079fbe26db2f219a22f0249c9c529099899ef
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c31b089296b3..1ffd3e933be8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17645,10 +17645,10 @@ with self;
 
   IO = buildPerlPackage {
     pname = "IO";
-    version = "1.51";
+    version = "1.55";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-1.51.tar.gz";
-      hash = "sha256-VJPqVZmHKM0rfsuCNMWPtdXfJwmNDwet3KIkRNdhbOA=";
+      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-1.55.tar.gz";
+      hash = "sha256-BEOv67mkjylhHpsXoBf0MLURZ6SY+kZGwH+NzgO2uV8=";
     };
     doCheck = false;
     meta = {
