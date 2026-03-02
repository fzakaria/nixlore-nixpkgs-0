From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] perlPackages.LogDispatchouli: 3.007 -> 3.013
Date: Mon, 02 Mar 2026 09:00:59 +0000
Message-ID: <495754.patch.51001b92b87b@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/51001b92b87bcf13f96a9987fdd9446441b3bf4f
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ac9f3b0e7593..6ad63e877559 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20192,19 +20192,24 @@ with self;
 
   LogDispatchouli = buildPerlPackage {
     pname = "Log-Dispatchouli";
-    version = "3.007";
+    version = "3.013";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/Log-Dispatchouli-3.007.tar.gz";
-      hash = "sha256-mIEYlllSukmo+nkaZTaIDIkBf0651ywXRe1n0VwNJyw=";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Log-Dispatchouli-3.013.tar.gz";
+      hash = "sha256-lVOXBSrylt1p1gW9TdfNEAcn1i53H3dSfDqnYoYBZ5E=";
     };
     buildInputs = [
+      JSONMaybeXS
       TestDeep
       TestFatal
     ];
     propagatedBuildInputs = [
+      LogDispatch
       LogDispatchArray
+      ParamsUtil
       StringFlogger
+      SubExporter
       SubExporterGlobExporter
+      TryTiny
     ];
     meta = {
       description = "Simple wrapper around Log::Dispatch";
