From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] perlPackages.MathRound: 0.07 -> 0.08
Date: Mon, 02 Mar 2026 09:01:25 +0000
Message-ID: <495754.patch.3ab38472bea6@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/3ab38472bea6475df310b5ca26d81e58b7a0f916
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 335767027f43..f97d386b80bd 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21453,10 +21453,10 @@ with self;
 
   MathRound = buildPerlPackage {
     pname = "Math-Round";
-    version = "0.07";
+    version = "0.08";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GR/GROMMEL/Math-Round-0.07.tar.gz";
-      hash = "sha256-c6cymoblSlwppEA4LlgDCVtY8zEp5hod8Ak7SCTekyc=";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/Math-Round-0.08.tar.gz";
+      hash = "sha256-e00nda07hZpf1h9/P8XPukKxoQ3whtLtFaCucSyP1AI=";
     };
     meta = {
       description = "Perl extension for rounding numbers";
