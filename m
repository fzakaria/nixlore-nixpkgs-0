From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] perlPackages.MailSPF: 2.9.0 -> 3.20250505
Date: Mon, 02 Mar 2026 09:01:14 +0000
Message-ID: <495754.patch.64cd263e09c0@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/64cd263e09c09abf49670a0702fd9fdf90736589
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0f527e52b3dd..4d5c9d04b9fa 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20902,15 +20902,15 @@ with self;
 
   MailSPF = buildPerlPackage {
     pname = "Mail-SPF";
-    version = "2.9.0";
+    version = "3.20250505";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JM/JMEHNLE/mail-spf/Mail-SPF-v2.9.0.tar.gz";
-      hash = "sha256-YctZFfHHrMepMf/Bv8EpG9+sVV4qRusjkbmV6p7LYWI=";
+      url = "mirror://cpan/authors/id/A/AD/ADAVIS/Mail-SPF-3.20250505.tar.gz";
+      hash = "sha256-msYNALlX6Em6/pCo3v3u4uX/qxyHrFpKvEUodemQSGM=";
     };
     # remove this patch patches = [ ../development/perl-modules/Mail-SPF.patch ];
 
     buildInputs = [
-      ModuleBuild
+      NetDNS
       NetDNSResolverProgrammable
     ];
     propagatedBuildInputs = [
