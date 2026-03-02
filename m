From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] perlPackages.ModuleBuildTiny: 0.047 -> 0.052
Date: Mon, 02 Mar 2026 09:01:34 +0000
Message-ID: <495754.patch.7085192e18ab@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/7085192e18ab4a060f0d21e5f1d26c3427f9585e
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 833be59c3d0c..a2785c118eb5 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22311,13 +22311,18 @@ with self;
 
   ModuleBuildTiny = buildPerlModule {
     pname = "Module-Build-Tiny";
-    version = "0.047";
+    version = "0.052";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEONT/Module-Build-Tiny-0.047.tar.gz";
-      hash = "sha256-cSYOlCG5PDPdGz59DPFfdZwMp8dT+oQCeew75w+PjJ0=";
+      url = "mirror://cpan/authors/id/L/LE/LEONT/Module-Build-Tiny-0.052.tar.gz";
+      hash = "sha256-vRBFLJ8k1LT+WUEm460jG6ts6/FqzaQKTo3HhJB+uH8=";
     };
-    buildInputs = [ FileShareDir ];
+    buildInputs = [
+      ExtUtilsConfig
+      ExtUtilsHelpers
+      ExtUtilsInstallPaths
+    ];
     propagatedBuildInputs = [
+      ExtUtilsConfig
       ExtUtilsHelpers
       ExtUtilsInstallPaths
     ];
