From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] perlPackages.LinuxFD: 0.014 -> 0.017
Date: Mon, 02 Mar 2026 09:00:55 +0000
Message-ID: <495754.patch.3a92dbb97b38@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/3a92dbb97b3804ba263b5db7aa5af1d3216fbcb2
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1677fb42eae8..c66e16918d5f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19398,12 +19398,12 @@ with self;
 
   LinuxFD = buildPerlModule {
     pname = "Linux-FD";
-    version = "0.014";
+    version = "0.017";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEONT/Linux-FD-0.014.tar.gz";
-      hash = "sha256-eDHcJkxG2bh/dkNhdNdmFBRSQ2Mwg+CQqrTZo1LwQ60=";
+      url = "mirror://cpan/authors/id/L/LE/LEONT/Linux-FD-0.017.tar.gz";
+      hash = "sha256-EtvBV/Dp9cjZDfEX+GDL0+2J1D/LD+mQRtqocwNdX5A=";
     };
-    buildInputs = [ TestException ];
+    buildInputs = [ ModuleBuild ];
     propagatedBuildInputs = [ SubExporter ];
     meta = {
       description = "Linux specific special filehandles";
