From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] perlPackages.IOInteractive: 1.025 -> 1.027
Date: Mon, 02 Mar 2026 09:00:41 +0000
Message-ID: <495754.patch.9bfcd665d034@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/9bfcd665d034fa228e5ff75435053c04b9418e02
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 69c2b8e4d278..75f96366b1c1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17880,10 +17880,10 @@ with self;
 
   IOInteractive = buildPerlPackage {
     pname = "IO-Interactive";
-    version = "1.025";
+    version = "1.027";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BD/BDFOY/IO-Interactive-1.025.tar.gz";
-      hash = "sha256-yh7G+6t6AnXdLpz2e3yw4ARYY/MVMyEMfcVEYxtqqqc=";
+      url = "mirror://cpan/authors/id/B/BR/BRIANDFOY/IO-Interactive-1.027.tar.gz";
+      hash = "sha256-MKqjRqD2ZPg3dQsbmztRHnjHd5KW+4874xquW3P377c=";
     };
     meta = {
       description = "Utilities for interactive I/O";
