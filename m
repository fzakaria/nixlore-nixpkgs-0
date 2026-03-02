From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] perlPackages.Logger: 0.040 -> 0.042
Date: Mon, 02 Mar 2026 09:01:00 +0000
Message-ID: <495754.patch.dbe0bf6fa1da@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/dbe0bf6fa1dae796dcac02e5ad23f8e31856cedd
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6ad63e877559..6fadf7ece037 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20039,10 +20039,10 @@ with self;
 
   Logger = buildPerlPackage {
     pname = "Log-ger";
-    version = "0.040";
+    version = "0.042";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PERLANCAR/Log-ger-0.040.tar.gz";
-      hash = "sha256-6JEdM4ePoWmeQ+jQpU7V1WEEA4Z/9cM5+TQQPRfsZLA=";
+      url = "mirror://cpan/authors/id/P/PE/PERLANCAR/Log-ger-0.042.tar.gz";
+      hash = "sha256-eZa8pb5ZXj7Q2rbBz+NR7DeE7iRHvA8knhp5Wrg9Etk=";
     };
     meta = {
       description = "Lightweight, flexible logging framework";
