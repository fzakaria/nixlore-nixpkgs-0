From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] perlPackages.MooXStrictConstructor: 0.011 -> 0.013
Date: Mon, 02 Mar 2026 09:01:50 +0000
Message-ID: <495754.patch.a5fa52cfea64@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/a5fa52cfea64ea6dd876bb1a89043049d7d312e3
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 33ead9ac9875..27d24ff1c117 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23622,15 +23622,12 @@ with self;
 
   MooXStrictConstructor = buildPerlPackage {
     pname = "MooX-StrictConstructor";
-    version = "0.011";
+    version = "0.013";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HA/HARTZELL/MooX-StrictConstructor-0.011.tar.gz";
-      hash = "sha256-2jgvgi/8TiKgOqQZpCVydJmdNtiaThI27PT892vGU+I=";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/MooX-StrictConstructor-0.013.tar.gz";
+      hash = "sha256-uVakoP7z5Ig3pXO4nZnfs5n/+JASynfn2A19dvBLTps=";
     };
-    propagatedBuildInputs = [
-      Moo
-      strictures
-    ];
+    propagatedBuildInputs = [ Moo ];
     buildInputs = [ TestFatal ];
     meta = {
       description = "Make your Moo-based object constructors blow up on unknown attributes";
