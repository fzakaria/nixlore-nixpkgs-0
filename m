From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] perlPackages.Mojomysql: 1.26 -> 1.28
Date: Mon, 02 Mar 2026 09:01:48 +0000
Message-ID: <495754.patch.529e939d36de@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/529e939d36ded4f9539dc3bd8dffefc3d3f31403
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d4994c91f432..9320e40faf2d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23261,13 +23261,14 @@ with self;
 
   Mojomysql = buildPerlPackage {
     pname = "Mojo-mysql";
-    version = "1.26";
+    version = "1.28";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojo-mysql-1.26.tar.gz";
-      hash = "sha256-H9LjBlr4Je9N2x2W9g9MVc9NCCD77L0wrHGdTeJx5rw=";
+      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojo-mysql-1.28.tar.gz";
+      hash = "sha256-2aJl7iUzYWHB8PjrgwGj0s99kHpacwz6SBBbGor/MsU=";
     };
     propagatedBuildInputs = [
       DBDmysql
+      DBI
       Mojolicious
       SQLAbstract
     ];
