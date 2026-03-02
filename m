From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] perlPackages.MooXCmd: 0.017 -> 1.000
Date: Mon, 02 Mar 2026 09:01:49 +0000
Message-ID: <495754.patch.3d3513dbea55@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/3d3513dbea55605317cf5571acba106e689ca28f
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9320e40faf2d..33ead9ac9875 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23874,14 +23874,15 @@ with self;
 
   MooXCmd = buildPerlPackage {
     pname = "MooX-Cmd";
-    version = "0.017";
+    version = "1.000";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RE/REHSACK/MooX-Cmd-0.017.tar.gz";
-      hash = "sha256-lD/yjaqAiXMnx8X+xacQDPqsktrw+fl8OOOnfQCucPU=";
+      url = "mirror://cpan/authors/id/G/GE/GETTY/MooX-Cmd-1.000.tar.gz";
+      hash = "sha256-2MDmRDHPNEe7XNaXEnfvU+NBIr0yrEKucZvbFfimDxY=";
     };
     propagatedBuildInputs = [
       ListMoreUtils
       ModulePluggable
+      ModuleRuntime
       Moo
       PackageStash
       ParamsUtil
