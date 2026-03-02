From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] perlPackages.MockConfig: 0.03 -> 0.05
Date: Mon, 02 Mar 2026 09:01:31 +0000
Message-ID: <495754.patch.f4381365a74b@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/f4381365a74b6ab9b790b88935e47e4b8964d0fb
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a1adecd0dbda..09e2e44700ca 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22136,10 +22136,10 @@ with self;
 
   MockConfig = buildPerlPackage {
     pname = "Mock-Config";
-    version = "0.03";
+    version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RU/RURBAN/Mock-Config-0.03.tar.gz";
-      hash = "sha256-pbg0V1fKTyuTNfW+FOk+u7UChlIzp1W/U7xxVt7sABs=";
+      url = "mirror://cpan/authors/id/R/RU/RURBAN/Mock-Config-0.05.tar.gz";
+      hash = "sha256-IAFwlsZGT71ZrnVJ+8Zjv7DJAU16w6RXqBp+QIJo9iw=";
     };
     meta = {
       description = "Temporarily set Config or XSConfig values";
