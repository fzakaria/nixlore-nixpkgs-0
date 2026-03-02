From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] perlPackages.MojoDOM58: 3.001 -> 3.002
Date: Mon, 02 Mar 2026 09:01:42 +0000
Message-ID: <495754.patch.60ace3072cdb@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/60ace3072cdb78b30773b2efbc37608cff1a6eb4
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 71fec7ea6c1a..5f9ac43d53d1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22930,10 +22930,10 @@ with self;
 
   MojoDOM58 = buildPerlPackage {
     pname = "Mojo-DOM58";
-    version = "3.001";
+    version = "3.002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DB/DBOOK/Mojo-DOM58-3.001.tar.gz";
-      hash = "sha256-GLJtVB5TFEFa3d8xQ2nZQMi6BrESNMpQb9vmzyJPV5Y=";
+      url = "mirror://cpan/authors/id/D/DB/DBOOK/Mojo-DOM58-3.002.tar.gz";
+      hash = "sha256-GwZgNaM1UylsnpcNQZa3WYQqSvHXJ7GVpgtdsKwU4zg=";
     };
     meta = {
       description = "Minimalistic HTML/XML DOM parser with CSS selectors";
