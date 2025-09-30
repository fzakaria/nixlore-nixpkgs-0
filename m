From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixODBC: 2.3.12 -> 2.3.13
Date: Tue, 30 Sep 2025 00:35:41 +0000
Message-ID: <447352.patch.fe1681a61094@nixpkgs.nixlore.dev>
In-Reply-To: <447352@nixpkgs.nixlore.dev>
References: <447352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447352/commits/fe1681a61094e692110bbb005e60c676dc08b923
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unixODBC/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unixODBC/package.nix b/pkgs/by-name/un/unixODBC/package.nix
index 62787cb2228b..508ace1cdc04 100644
--- a/pkgs/by-name/un/unixODBC/package.nix
+++ b/pkgs/by-name/un/unixODBC/package.nix
@@ -6,14 +6,14 @@
 
 stdenv.mkDerivation rec {
   pname = "unixODBC";
-  version = "2.3.12";
+  version = "2.3.13";
 
   src = fetchurl {
     urls = [
       "ftp://ftp.unixodbc.org/pub/unixODBC/${pname}-${version}.tar.gz"
       "https://www.unixodbc.org/${pname}-${version}.tar.gz"
     ];
-    sha256 = "sha256-8hBQFEXOIb9ge6Ue+MEl4Q4i3/3/7Dd2RkYt9fAZFew=";
+    sha256 = "sha256-EZr+9fTLBOeAymz3YyZbn7K5nEwRNJo/nKsUBp0sfCs=";
   };
 
   configureFlags = [
