From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] perlPackages.MockMonkeyPatch: 1.02 -> 1.03
Date: Mon, 02 Mar 2026 09:01:32 +0000
Message-ID: <495754.patch.f9d834f6ffab@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/f9d834f6ffaba67dcebde472790c1b1b810990e8
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 09e2e44700ca..91ab0801563b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25045,10 +25045,10 @@ with self;
 
   MockMonkeyPatch = buildPerlModule {
     pname = "Mock-MonkeyPatch";
-    version = "1.02";
+    version = "1.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mock-MonkeyPatch-1.02.tar.gz";
-      hash = "sha256-xbaUTKVP6DVXN2cwYO1OnvhyNyZXfXluHK5eVr8bAYE=";
+      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mock-MonkeyPatch-1.03.tar.gz";
+      hash = "sha256-rMWGUwy2LoFBZsrPt5K4l3tsPVbHexaearHDDUjh1YU=";
     };
     buildInputs = [ ModuleBuildTiny ];
     meta = {
