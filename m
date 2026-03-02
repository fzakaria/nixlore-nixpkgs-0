From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] perlPackages.ModuleExtractVERSION: 1.116 -> 1.119
Date: Mon, 02 Mar 2026 09:01:35 +0000
Message-ID: <495754.patch.55174e132bd9@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/55174e132bd9a67d574a1f1098c1f77ad71334b6
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a2785c118eb5..6873ec75fb8a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22479,10 +22479,10 @@ with self;
 
   ModuleExtractVERSION = buildPerlPackage {
     pname = "Module-Extract-VERSION";
-    version = "1.116";
+    version = "1.119";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BD/BDFOY/Module-Extract-VERSION-1.116.tar.gz";
-      hash = "sha256-QZA6BoUXgoU0X12oVdkluUVO5xCpeV48TDJ7ri9Vdpg=";
+      url = "mirror://cpan/authors/id/B/BR/BRIANDFOY/Module-Extract-VERSION-1.119.tar.gz";
+      hash = "sha256-Fys0XjtlsZaXoKxRP+asHyDvj+XtPYjNQlwrT+vEXfU=";
     };
     meta = {
       homepage = "https://github.com/briandfoy/module-extract-version";
