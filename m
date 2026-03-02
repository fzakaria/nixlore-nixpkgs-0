From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] perlPackages.NetHTTP: 6.23 -> 6.24
Date: Mon, 02 Mar 2026 09:02:05 +0000
Message-ID: <495754.patch.606bd116150e@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/606bd116150e8f4036627e4d09fcf58de8069b28
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b20bfef06b60..d66ea56df8f9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25954,10 +25954,10 @@ with self;
 
   NetHTTP = buildPerlPackage {
     pname = "Net-HTTP";
-    version = "6.23";
+    version = "6.24";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/Net-HTTP-6.23.tar.gz";
-      hash = "sha256-DWXAndbIWJsq4RGBdNPBphcDtuz8FKNEKox0r2XgyU4=";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/Net-HTTP-6.24.tar.gz";
+      hash = "sha256-KQ7ZqXsFx5NbBI5tKjVgNYcfypitcsAcWWFyat+FyDw=";
     };
     propagatedBuildInputs = [ URI ];
     __darwinAllowLocalNetworking = true;
