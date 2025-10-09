From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixODBC: 2.3.12 -> 2.3.14
Date: Thu, 09 Oct 2025 05:57:01 +0000
Message-ID: <450185.patch.711b86ce2446@nixpkgs.nixlore.dev>
In-Reply-To: <450185@nixpkgs.nixlore.dev>
References: <450185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450185/commits/711b86ce2446a3f9105b9e82b9a6cfe0124bf168
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unixODBC/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unixODBC/package.nix b/pkgs/by-name/un/unixODBC/package.nix
index 62787cb2228b..eac6e729ef82 100644
--- a/pkgs/by-name/un/unixODBC/package.nix
+++ b/pkgs/by-name/un/unixODBC/package.nix
@@ -6,14 +6,14 @@
 
 stdenv.mkDerivation rec {
   pname = "unixODBC";
-  version = "2.3.12";
+  version = "2.3.14";
 
   src = fetchurl {
     urls = [
       "ftp://ftp.unixodbc.org/pub/unixODBC/${pname}-${version}.tar.gz"
       "https://www.unixodbc.org/${pname}-${version}.tar.gz"
     ];
-    sha256 = "sha256-8hBQFEXOIb9ge6Ue+MEl4Q4i3/3/7Dd2RkYt9fAZFew=";
+    sha256 = "sha256-TigU3j4B/DCwufdeg7taupGrA4TulRKGUEu3AgVSR3E=";
   };
 
   configureFlags = [
