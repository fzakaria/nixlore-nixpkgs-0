From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] perlPackages.HashMergeSimple: 0.051 -> 0.052
Date: Mon, 02 Mar 2026 09:00:36 +0000
Message-ID: <495754.patch.4dd951eb8c2b@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/4dd951eb8c2b58b4da15394d846a25b31470a226
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 15c30f39698e..c31b089296b3 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15975,16 +15975,15 @@ with self;
 
   HashMergeSimple = buildPerlPackage {
     pname = "Hash-Merge-Simple";
-    version = "0.051";
+    version = "0.052";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RO/ROKR/Hash-Merge-Simple-0.051.tar.gz";
-      hash = "sha256-HFYyeHPS8E1XInd/BEhj2WiRBGaZd0DVWnVAccYoe3M=";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/Hash-Merge-Simple-0.052.tar.gz";
+      hash = "sha256-wn8giVgUqW4MW9DKMxW/kB15cG47q0qw2UbevCxCnAs=";
     };
     buildInputs = [
       TestDeep
       TestDifferences
       TestException
-      TestMost
       TestWarn
     ];
     propagatedBuildInputs = [ Clone ];
