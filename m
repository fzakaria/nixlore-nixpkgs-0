From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] perlPackages.Memoize: 1.16 -> 1.17
Date: Mon, 02 Mar 2026 09:01:27 +0000
Message-ID: <495754.patch.7c28c53ee1a9@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/7c28c53ee1a99cc2479eeb99effd9c0d258b8431
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index bff282ec7073..2022fa3aa609 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21607,10 +21607,10 @@ with self;
 
   Memoize = buildPerlPackage {
     pname = "Memoize";
-    version = "1.16";
+    version = "1.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AR/ARISTOTLE/Memoize-1.16.tar.gz";
-      hash = "sha256-CRlSvPSS7O41ueW41ykgxYAjRB15IIwduHg3xcV4B74=";
+      url = "mirror://cpan/authors/id/A/AR/ARISTOTLE/Memoize-1.17.tar.gz";
+      hash = "sha256-K+7wr7JDjlQsWZtUsXooMOM39T1p/OGfKISVV0OEZpY=";
     };
     meta = {
       description = "Make functions faster by trading space for time";
