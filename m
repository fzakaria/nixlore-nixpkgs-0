From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] perlPackages.DBI: 1.653 -> 1.656
Date: Tue, 17 Nov 2026 12:02:10 +0000
Message-ID: <589485.patch.ce6680fee138@nixpkgs.nixlore.dev>
In-Reply-To: <589485@nixpkgs.nixlore.dev>
References: <589485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589485/commits/ce6680fee138fa803548013798d4d53233be3430
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-88815, CVE-2026-88816, CVE-2026-108518 and
CVE-2026-111879.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
(cherry picked from commit a22484d148af1d493b49db8258aac2d2721fed39)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1de41efd9bd2..2a47687d01a5 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10151,11 +10151,11 @@ with self;
 
   DBI = buildPerlPackage {
     pname = "DBI";
-    version = "1.653";
+    version = "1.656";
 
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HM/HMBRAND/DBI-1.653.tgz";
-      hash = "sha256-qYwh/Tfu2PhBFyh10XXZcv6H8GPX0NKjt3ZZCLsl61g=";
+      url = "mirror://cpan/authors/id/H/HM/HMBRAND/DBI-1.656.tgz";
+      hash = "sha256-q18rmu8AlR7UWYcj1hMaALA+aBk0eN1eXyEQFVIKbvA=";
     };
 
     env = lib.optionalAttrs stdenv.cc.isGNU {
