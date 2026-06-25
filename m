From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.ModuleCPANTSAnalyse: 1.02 -> 1.03
Date: Thu, 25 Jun 2026 08:18:13 +0000
Message-ID: <535185.patch.18b1c6226391@nixpkgs.nixlore.dev>
In-Reply-To: <535185@nixpkgs.nixlore.dev>
References: <535185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535185/commits/18b1c6226391349e1d3ef2d43de86b3dfd0e664b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3cf8a274f583..7a322aaeeb2e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22101,17 +22101,11 @@ with self;
 
   ModuleCPANTSAnalyse = buildPerlPackage {
     pname = "Module-CPANTS-Analyse";
-    version = "1.02";
+    version = "1.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/Module-CPANTS-Analyse-1.02.tar.gz";
-      hash = "sha256-nhFzm5zQi6LXWllzfx+yl/RYA/KJBjxcdZv8eP1Rbns=";
+      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/Module-CPANTS-Analyse-1.03.tar.gz";
+      hash = "sha256-0OqFHALrJwA9gkJUeDdVJTn/YdTwhwKM3q0Advu9Rjo=";
     };
-
-    # Fails with 'symlinks not listed in MANIFEST is not ignored for a non-local distribution'
-    postPatch = ''
-      rm -f t/analyse/manifest.t
-    '';
-
     propagatedBuildInputs = [
       ArchiveAnyLite
       ArrayDiff
