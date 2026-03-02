From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] perlPackages.MIMEEncWords: 1.014.3 -> 1.015.0
Date: Mon, 02 Mar 2026 09:01:03 +0000
Message-ID: <495754.patch.d224d2a8d44a@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/d224d2a8d44a8d07a231719616a1cd63c554f15c
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5806b658e9ef..8d71ca311a53 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21865,10 +21865,10 @@ with self;
 
   MIMEEncWords = buildPerlPackage {
     pname = "MIME-EncWords";
-    version = "1.014.3";
+    version = "1.015.0";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEZUMI/MIME-EncWords-1.014.3.tar.gz";
-      hash = "sha256-6a+1SGEdTn5sULfwa70rG7KAjjeoEN7vtTfGevVIUjg=";
+      url = "mirror://cpan/authors/id/N/NE/NEZUMI/MIME-EncWords-1.015.0.tar.gz";
+      hash = "sha256-I+8GWJeCEze90WSH5l4qN5g4M0giXHLNdiuzdBrQCbU=";
     };
     propagatedBuildInputs = [ MIMECharset ];
     meta = {
