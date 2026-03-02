From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] perlPackages.MooseXTypes: 0.50 -> 0.51
Date: Mon, 02 Mar 2026 09:01:54 +0000
Message-ID: <495754.patch.89c1087fb90e@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/89c1087fb90eff6b1dff0112ce36ead9104e395a
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7a5b3c152bda..ae5cb24c444d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24749,20 +24749,24 @@ with self;
 
   MooseXTypes = buildPerlModule {
     pname = "MooseX-Types";
-    version = "0.50";
+    version = "0.51";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-0.50.tar.gz";
-      hash = "sha256-nNh7NJLL8L6dLfkxeyrfn8MGY3cOaZBmVL6j9BsXywg=";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-0.51.tar.gz";
+      hash = "sha256-pTdMewJzIgI5sZ3aiLgk3XO5U5jJE8XJ4wXtvbXgJw8=";
     };
     buildInputs = [
       ModuleBuildTiny
+      Moose
       TestFatal
-      TestRequires
+      TestNeeds
     ];
     propagatedBuildInputs = [
       CarpClan
+      ModuleRuntime
       Moose
+      SubExporter
       SubExporterForMethods
+      SubInstall
       namespaceautoclean
     ];
     meta = {
