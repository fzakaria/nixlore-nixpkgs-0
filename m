From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] perlPackages.LogContextual: 0.008001 -> 0.009001
Date: Mon, 02 Mar 2026 09:00:58 +0000
Message-ID: <495754.patch.f442ef7453f1@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/f442ef7453f18e47b00454fd305436a568b8e8e1
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 454c552a333e..ac9f3b0e7593 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19946,15 +19946,17 @@ with self;
 
   LogContextual = buildPerlPackage {
     pname = "Log-Contextual";
-    version = "0.008001";
+    version = "0.009001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/F/FR/FREW/Log-Contextual-0.008001.tar.gz";
-      hash = "sha256-uTy8+7h5bVHINuOwAkPNpWMICMFSwU7uXyDKCclFGZM=";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/Log-Contextual-0.009001.tar.gz";
+      hash = "sha256-51aHKEv+A7Dka/ncUwbmXu1oBwjsg+SgD+KWCLj9zJE=";
     };
-    buildInputs = [ TestFatal ];
+    buildInputs = [
+      TestFatal
+      TestNeeds
+    ];
     propagatedBuildInputs = [
       DataDumperConcise
-      ExporterDeclare
       Moo
     ];
     meta = {
