From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] perlPackages.HTMLParser: 3.81 -> 3.83
Date: Mon, 02 Mar 2026 09:00:29 +0000
Message-ID: <495754.patch.6fddb216002e@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/6fddb216002e809ee5d6a5b21456b08db1664ca5
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f6da5d90b2c4..a93f8ea667fe 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16504,15 +16504,17 @@ with self;
 
   HTMLParser = buildPerlPackage {
     pname = "HTML-Parser";
-    version = "3.81";
+    version = "3.83";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTML-Parser-3.81.tar.gz";
-      hash = "sha256-wJEKXI+S+IF+3QbM/SJLocLr6MEPVR8DJYeh/IPWL/I=";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTML-Parser-3.83.tar.gz";
+      hash = "sha256-cnjOl5ElYTKyanGlcZRRhEcEu5Z0tYMCw0ht9DWE+MA=";
     };
     propagatedBuildInputs = [
       HTMLTagset
       HTTPMessage
+      URI
     ];
+    buildInputs = [ URI ];
     meta = {
       description = "HTML parser class";
       homepage = "https://github.com/libwww-perl/HTML-Parser";
