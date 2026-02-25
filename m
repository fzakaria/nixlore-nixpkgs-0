From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmaxminddb: 1.12.2 -> 1.13.3
Date: Wed, 25 Feb 2026 01:43:59 +0000
Message-ID: <493874.patch.efba1c47ce26@nixpkgs.nixlore.dev>
In-Reply-To: <493874@nixpkgs.nixlore.dev>
References: <493874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493874/commits/efba1c47ce26c9fdc0351063f563de38260ea5b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmaxminddb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmaxminddb/package.nix b/pkgs/by-name/li/libmaxminddb/package.nix
index 5d876e375df9..950502c06d38 100644
--- a/pkgs/by-name/li/libmaxminddb/package.nix
+++ b/pkgs/by-name/li/libmaxminddb/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libmaxminddb";
-  version = "1.12.2";
+  version = "1.13.3";
 
   src = fetchurl {
     url = meta.homepage + "/releases/download/${version}/libmaxminddb-${version}.tar.gz";
-    sha256 = "sha256-G/v477o+1kYuBOIlkGrVzl/pWKo9YmoSNbKiJT1gB0M=";
+    sha256 = "sha256-pmUC6nbq2+F/LNb9cIlGd3JTly0q6BV97hsjovtSgXE=";
   };
 
   meta = {
