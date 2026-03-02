From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] perlPackages.LongJump: 0.000001 -> 0.000003
Date: Mon, 02 Mar 2026 09:01:01 +0000
Message-ID: <495754.patch.ea9b3eac5216@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/ea9b3eac521696b409dccedf75dd12eab8bdc125
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6fadf7ece037..f534b2ecb96d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20262,12 +20262,13 @@ with self;
 
   LongJump = buildPerlPackage {
     pname = "Long-Jump";
-    version = "0.000001";
+    version = "0.000003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/EX/EXODIST/Long-Jump-0.000001.tar.gz";
-      hash = "sha256-1dZFbYaZK1Wdj2b8kJYPkZKSzTgDwTQD+qxXV2LHevQ=";
+      url = "mirror://cpan/authors/id/E/EX/EXODIST/Long-Jump-0.000003.tar.gz";
+      hash = "sha256-W0rvEiHdo92XCOe42nP/2LjbvPVxcmrGz6EVWgw4IGQ=";
     };
     buildInputs = [ Test2Suite ];
+    propagatedBuildInputs = [ Importer ];
     meta = {
       description = "Mechanism for returning to a specific point from a deeply nested stack";
       license = with lib.licenses; [
