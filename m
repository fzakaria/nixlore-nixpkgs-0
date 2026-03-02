From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] perlPackages.MooseXTypesDateTime: 0.13 -> 0.14
Date: Mon, 02 Mar 2026 09:01:56 +0000
Message-ID: <495754.patch.75d3109b64d1@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/75d3109b64d1f7e22f899d5ae1f11e92028bff70
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 74460a5813e1..c21f9deb9374 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24807,18 +24807,23 @@ with self;
 
   MooseXTypesDateTime = buildPerlModule {
     pname = "MooseX-Types-DateTime";
-    version = "0.13";
+    version = "0.14";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-DateTime-0.13.tar.gz";
-      hash = "sha256-uJ+iZjb2oX6qOGi0UUNARytou9whYaHXmiKhv1sdOcY=";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-DateTime-0.14.tar.gz";
+      hash = "sha256-Y9/UXFuQ+6lL6VglS4VFy6Tlp6XeBttiUpzZkNGFY+o=";
     };
     buildInputs = [
       ModuleBuildTiny
+      Moose
       TestFatal
     ];
     propagatedBuildInputs = [
       DateTime
+      DateTimeLocale
+      DateTimeTimeZone
+      Moose
       MooseXTypes
+      namespaceclean
     ];
     meta = {
       description = "DateTime related constraints and coercions for Moose";
