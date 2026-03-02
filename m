From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] perlPackages.ModuleFind: 0.16 -> 0.17
Date: Mon, 02 Mar 2026 09:01:36 +0000
Message-ID: <495754.patch.69c3188a91cf@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/69c3188a91cf234db51b600a91599ceb1ced8328
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6873ec75fb8a..f147aed74a93 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22493,10 +22493,10 @@ with self;
 
   ModuleFind = buildPerlPackage {
     pname = "Module-Find";
-    version = "0.16";
+    version = "0.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CR/CRENZ/Module-Find-0.16.tar.gz";
-      hash = "sha256-S8qqN2kVAUco1PUzqYxbWdZlBRzTzbr8lg5aZv0TEJI=";
+      url = "mirror://cpan/authors/id/C/CR/CRENZ/Module-Find-0.17.tar.gz";
+      hash = "sha256-df8cjJjowFN2kmRc1i0qTEirCXsdSl6kKiUwUJjX/Tk=";
     };
     meta = {
       description = "Find and use installed modules in a (sub)category";
