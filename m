From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.ConvertASN1: 0.34 -> 0.37 (#591305)
Date: Mon, 07 Dec 2026 18:58:36 +0000
Message-ID: <598887.patch.1db361249d38@nixpkgs.nixlore.dev>
In-Reply-To: <598887@nixpkgs.nixlore.dev>
References: <598887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598887/commits/1db361249d381ba484a0cd6a0d802498249385aa
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 81601ffaf2de..a6e80fe52369 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6463,10 +6463,10 @@ with self;
 
   ConvertASN1 = buildPerlPackage {
     pname = "Convert-ASN1";
-    version = "0.34";
+    version = "0.37";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TI/TIMLEGGE/Convert-ASN1-0.34.tar.gz";
-      hash = "sha256-pijXydOQVo+3Y1mXX6A/YmzlfxDcF5gOjjWH13E+Tuc=";
+      url = "mirror://cpan/authors/id/T/TI/TIMLEGGE/Convert-ASN1-0.37.tar.gz";
+      hash = "sha256-ASuQu7kx4Ek0ChFNvFEPhFMJ2cp2zGxPrXUdMXtL8Po=";
     };
     meta = {
       description = "ASN.1 Encode/Decode library";
