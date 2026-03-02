From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] perlPackages.MIMELite: 3.033 -> 3.038
Date: Mon, 02 Mar 2026 09:01:04 +0000
Message-ID: <495754.patch.0b2ee97a182b@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/0b2ee97a182b4f56c09cdd1c4aaac6aa1114a38c
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8d71ca311a53..fa7cb83233d8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21884,10 +21884,10 @@ with self;
 
   MIMELite = buildPerlPackage {
     pname = "MIME-Lite";
-    version = "3.033";
+    version = "3.038";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/MIME-Lite-3.033.tar.gz";
-      hash = "sha256-eKJ58dLiQlUcNH75ehP8Z1dmYCy4TCqAxWlAD082i6s=";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/MIME-Lite-3.038.tar.gz";
+      hash = "sha256-ButH23TVlNIlbPR5Tywlnp8/VLn2G5AFRObh2HniRPU=";
     };
     propagatedBuildInputs = [ EmailDateFormat ];
     meta = {
