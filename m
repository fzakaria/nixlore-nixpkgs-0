From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] perlPackages.MIMETypes: 2.24 -> 2.30
Date: Mon, 02 Mar 2026 09:01:06 +0000
Message-ID: <495754.patch.4f625aa6b549@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/4f625aa6b549b0be24eb2542209b48faa6d05c9b
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b085cb9e2407..1b36f186a1f2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21940,11 +21940,12 @@ with self;
 
   MIMETypes = buildPerlPackage {
     pname = "MIME-Types";
-    version = "2.24";
+    version = "2.30";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/MIME-Types-2.24.tar.gz";
-      hash = "sha256-Yp42HyKyIL5QwtpzVOI8BFF1dwmgPCWiLzFg7blMtl8=";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/MIME-Types-2.30.tar.gz";
+      hash = "sha256-8xsWZr30ILS2XDc84BKe40ndJLq0zRbH8Btpj+RQvm8=";
     };
+    buildInputs = [ TestPod ];
     meta = {
       description = "Definition of MIME types";
       homepage = "http://perl.overmeer.net/CPAN";
