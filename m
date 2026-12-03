From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl-packages: remove redundant attrs
Date: Thu, 03 Dec 2026 13:17:14 +0000
Message-ID: <597056.patch.4142f6ba318e@nixpkgs.nixlore.dev>
In-Reply-To: <597056@nixpkgs.nixlore.dev>
References: <597056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597056/commits/4142f6ba318e29746fd88569c2dc05869e1abacf
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 49cb65a2f4ca..1c9fdae0db67 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1543,8 +1543,6 @@ with self;
       TestPod
       TestPodCoverage
     ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       homepage = "https://sourcesup.renater.fr/projects/perlcas/";
       description = "Client library for JA-SIG CAS 2.0 authentication server";
@@ -1883,8 +1881,6 @@ with self;
       TestCPANMeta
       TestCPANMetaJSON
     ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       homepage = "https://github.com/pmqs/Archive-Zip-SimpleZip";
       description = "Read and Write Zip Archives";
@@ -7736,8 +7732,6 @@ with self;
       TestPodCoverage
       TestTaint
     ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "S/MIME message signing, verification, encryption and decryption";
       homepage = "https://metacpan.org/pod/Crypt::SMIME";
@@ -35851,8 +35845,6 @@ with self;
       TestPod
       TestPodCoverage
     ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Checks for taintedness of variables";
       license = with lib.licenses; [
@@ -35869,8 +35861,6 @@ with self;
       url = "mirror://cpan/authors/id/A/AV/AVAR/Taint-Util-0.08.tar.gz";
       hash = "sha256-eAR8ZSN+5MokUb2LRJNtsJo0o5JQA+zPQlW81/3Zdow=";
     };
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       homepage = "https://metacpan.org/pod/Taint::Util";
       description = "Test for and flip the taint flag without regex matches or eval";
