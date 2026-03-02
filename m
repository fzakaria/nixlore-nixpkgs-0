From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] perlPackages.Moose: 2.2206 -> 2.4000
Date: Mon, 02 Mar 2026 09:01:51 +0000
Message-ID: <495754.patch.cf8a4aa30dc0@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/cf8a4aa30dc0c8cfa6343d86fb651ad12957f7f6
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 27d24ff1c117..09c7a1573d62 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23464,29 +23464,31 @@ with self;
 
   Moose = buildPerlPackage {
     pname = "Moose";
-    version = "2.2206";
+    version = "2.4000";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/Moose-2.2206.tar.gz";
-      hash = "sha256-Z5csTivDn72jhRgXevDme7vrVIVi5OxLdZoaelg+UFs=";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/Moose-2.4000.tar.gz";
+      hash = "sha256-xL3L5NqutQ3PQOoX37FIPbIsuIMih6vYdipEq5j7Vh8=";
     };
     buildInputs = [
-      DistCheckConflicts
       CPANMetaCheck
-      TestCleanNamespaces
+      DistCheckConflicts
       TestFatal
       TestNeeds
-      TestRequires
     ];
     propagatedBuildInputs = [
+      ClassLoad
       ClassLoadXS
       DataOptList
       DevelGlobalDestruction
       DevelOverloadInfo
       DevelStackTrace
+      DistCheckConflicts
       EvalClosure
       MROCompat
+      ModuleRuntime
       ModuleRuntimeConflicts
       PackageDeprecationManager
+      PackageStash
       PackageStashXS
       ParamsUtil
       SubExporter
