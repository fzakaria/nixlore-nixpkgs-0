From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.PDFAPI2: 2.045 -> 2.049
Date: Mon, 07 Dec 2026 18:40:10 +0000
Message-ID: <598879.patch.50211fc50151@nixpkgs.nixlore.dev>
In-Reply-To: <598879@nixpkgs.nixlore.dev>
References: <598879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598879/commits/50211fc50151d358532931a1b5eb401f83fe21ae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 15de8a06514adf183a7be5ccaeab4b29e38b7f4c)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d50aa0d6967c..79b1b41837b8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -27922,10 +27922,10 @@ with self;
 
   PDFAPI2 = buildPerlPackage {
     pname = "PDF-API2";
-    version = "2.045";
+    version = "2.049";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SS/SSIMMS/PDF-API2-2.045.tar.gz";
-      hash = "sha256-tr204NDNZSYQP91YwXHgVgw2uEO3/jyk3cm7HkyDJAY=";
+      url = "mirror://cpan/authors/id/S/SS/SSIMMS/PDF-API2-2.049.tar.gz";
+      hash = "sha256-aI8+fCSpfK1C651KfI8LWDAZHwKNLpTKLbxRYQcKHN8=";
     };
     buildInputs = [
       TestException
