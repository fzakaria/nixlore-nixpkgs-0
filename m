From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.CGI: 4.59 -> 4.72
Date: Mon, 16 Nov 2026 10:33:34 +0000
Message-ID: <588958.patch.430774ddc6dd@nixpkgs.nixlore.dev>
In-Reply-To: <588958@nixpkgs.nixlore.dev>
References: <588958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588958/commits/430774ddc6ddc26d4c81b379de6d9fed8b160b20
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/leejo/CGI.pm/releases/tag/v4.60
https://github.com/leejo/CGI.pm/releases/tag/v4.61
https://github.com/leejo/CGI.pm/releases/tag/v4.62
https://github.com/leejo/CGI.pm/releases/tag/v4.63
https://github.com/leejo/CGI.pm/releases/tag/v4.64
https://github.com/leejo/CGI.pm/releases/tag/v4.65
https://github.com/leejo/CGI.pm/releases/tag/v4.66
https://github.com/leejo/CGI.pm/releases/tag/v4.67
https://github.com/leejo/CGI.pm/releases/tag/v4.68
https://github.com/leejo/CGI.pm/releases/tag/4.69
https://github.com/leejo/CGI.pm/releases/tag/v4.70
https://github.com/leejo/CGI.pm/releases/tag/v4.71
https://github.com/leejo/CGI.pm/releases/tag/v4.72
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 81c93ef8b897..58fce73ff0f9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4509,10 +4509,10 @@ with self;
 
   CGI = buildPerlPackage {
     pname = "CGI";
-    version = "4.59";
+    version = "4.72";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEEJO/CGI-4.59.tar.gz";
-      hash = "sha256-be5LibiLEOd8lvPAjRm1hq74M7F6Ql1hiq19KMJi+Rw=";
+      url = "mirror://cpan/authors/id/L/LE/LEEJO/CGI-4.72.tar.gz";
+      hash = "sha256-urwcpy2xiAg6HDgS3r6IxEc7lDsffGYigc1XxYCovdk=";
     };
     buildInputs = [
       TestDeep
