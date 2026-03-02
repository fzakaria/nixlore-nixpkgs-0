From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] perlPackages.ModernPerl: 1.20230106 -> 1.20250607
Date: Mon, 02 Mar 2026 09:01:33 +0000
Message-ID: <495754.patch.94b489fee3b3@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/94b489fee3b31ccf71455193bc403720d2df6718
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 91ab0801563b..833be59c3d0c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22152,11 +22152,11 @@ with self;
 
   ModernPerl = buildPerlPackage {
     pname = "Modern-Perl";
-    version = "1.20230106";
+    version = "1.20250607";
 
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CH/CHROMATIC/Modern-Perl-1.20230106.tar.gz";
-      hash = "sha256-BFncq4DOgrY0Yf2B7pTgbpplFdmPP7wxmDjdHmAoUfc=";
+      url = "mirror://cpan/authors/id/C/CH/CHROMATIC/Modern-Perl-1.20250607.tar.gz";
+      hash = "sha256-OO1+t7ka7tFTiHSD5JqagHouiWKrInzG/bXqTcQd8Sg=";
     };
     meta = {
       description = "Enable all of the features of Modern Perl with one import";
