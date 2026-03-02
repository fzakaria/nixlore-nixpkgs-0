From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] perlPackages.MooseXTypesCommon: 0.001014 -> 0.001015
Date: Mon, 02 Mar 2026 09:01:55 +0000
Message-ID: <495754.patch.4bb0e46dee8b@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/4bb0e46dee8b5dcc3572d23e99ee205c3c968fdb
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ae5cb24c444d..74460a5813e1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24781,17 +24781,20 @@ with self;
 
   MooseXTypesCommon = buildPerlModule {
     pname = "MooseX-Types-Common";
-    version = "0.001014";
+    version = "0.001015";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-Common-0.001014.tar.gz";
-      hash = "sha256-75Nxi20vJA1QtcOssadLTCoZGGllFHAAGoK+HzXQ7w8=";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-Common-0.001015.tar.gz";
+      hash = "sha256-KzDiCzJRM7uv6QemK0yH93ymG7qhFwIqxWr5Tig1oxM=";
     };
     buildInputs = [
       ModuleBuildTiny
       TestDeep
       TestWarnings
     ];
-    propagatedBuildInputs = [ MooseXTypes ];
+    propagatedBuildInputs = [
+      Moose
+      MooseXTypes
+    ];
     meta = {
       description = "Library of commonly used type constraints";
       homepage = "https://github.com/moose/MooseX-Types-Common";
