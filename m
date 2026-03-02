From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] perlPackages.MailDKIM: 1.20230911 -> 1.20240923
Date: Mon, 02 Mar 2026 09:01:11 +0000
Message-ID: <495754.patch.cfeea15fda8f@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/cfeea15fda8fa3143e2337b0b2f3f4e3f5638a7f
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f17b8268af34..daf097cc9edf 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20774,10 +20774,10 @@ with self;
 
   MailDKIM = buildPerlPackage {
     pname = "Mail-DKIM";
-    version = "1.20230911";
+    version = "1.20240923";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-DKIM-1.20230911.tar.gz";
-      hash = "sha256-kecxcoK3JM+9LJtuZjDvFDKISLb8UgPv1w3sL7hyaMo=";
+      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-DKIM-1.20240923.tar.gz";
+      hash = "sha256-Rd5G9dxNI7y2rWQBdZiB3UOWjqsg5z9vedlVdGfeIO4=";
     };
     propagatedBuildInputs = [
       CryptOpenSSLRSA
@@ -20788,8 +20788,10 @@ with self;
     ];
     doCheck = false; # tries to access the domain name system
     buildInputs = [
+      NetDNS
       NetDNSResolverMock
       TestRequiresInternet
+      YAML
       YAMLLibYAML
     ];
     meta = {
