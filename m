From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] perlPackages.MathRandom: 0.72 -> 0.75
Date: Mon, 02 Mar 2026 09:01:24 +0000
Message-ID: <495754.patch.2bfae281be3d@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/2bfae281be3dfe5add0350649c255d2622d956cb
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 66662382194e..335767027f43 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21379,10 +21379,10 @@ with self;
 
   MathRandom = buildPerlPackage {
     pname = "Math-Random";
-    version = "0.72";
+    version = "0.75";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GR/GROMMEL/Math-Random-0.72.tar.gz";
-      hash = "sha256-vgUiMogR2W3lBdnrrD0JY1kCb6jVw497uZmnjsW8JUw=";
+      url = "mirror://cpan/authors/id/D/DJ/DJERIUS/Math-Random-0.75.tar.gz";
+      hash = "sha256-cvnJTDL8xtzaFr0qXlD2ViOG0q/FKOXvs2mqLpWWAls=";
     };
     meta = {
       description = "Random Number Generators";
