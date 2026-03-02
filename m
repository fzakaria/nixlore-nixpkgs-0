From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] perlPackages.LogAny: 1.717 -> 1.718
Date: Mon, 02 Mar 2026 09:00:57 +0000
Message-ID: <495754.patch.564df08171c0@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/564df08171c01326ca277e8b4947fa9774dd2438
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index dda902b95483..454c552a333e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19885,10 +19885,10 @@ with self;
 
   LogAny = buildPerlPackage {
     pname = "Log-Any";
-    version = "1.717";
+    version = "1.718";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PR/PREACTION/Log-Any-1.717.tar.gz";
-      hash = "sha256-VmSdoPOQAjDJ49KSUssKdIBvst3r0igFrNc2iVmmW8o=";
+      url = "mirror://cpan/authors/id/P/PR/PREACTION/Log-Any-1.718.tar.gz";
+      hash = "sha256-tlt90PfSngX0mou6atQQg9lkftfCtg2LARWwbnlu4Zo=";
     };
     # Syslog test fails.
     preCheck = "rm t/syslog.t";
