From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eccodes: 2.44.0 -> 2.46.0
Date: Wed, 25 Feb 2026 16:48:39 +0000
Message-ID: <494087.patch.4fec61271677@nixpkgs.nixlore.dev>
In-Reply-To: <494087@nixpkgs.nixlore.dev>
References: <494087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494087/commits/4fec61271677752d89d186d7bfe517e77144e70b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/eccodes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ec/eccodes/package.nix b/pkgs/by-name/ec/eccodes/package.nix
index 5ea1a9d7df36..75ec70e455e4 100644
--- a/pkgs/by-name/ec/eccodes/package.nix
+++ b/pkgs/by-name/ec/eccodes/package.nix
@@ -17,11 +17,11 @@
 }:
 gccStdenv.mkDerivation rec {
   pname = "eccodes";
-  version = "2.44.0";
+  version = "2.46.0";
 
   src = fetchurl {
     url = "https://confluence.ecmwf.int/download/attachments/45757960/eccodes-${version}-Source.tar.gz";
-    hash = "sha256-x1+x+Rt2W2uLR3RjKopvvOyWk02wFftjwq0lYK7dRDs=";
+    hash = "sha256-fZWSU9XjSusWyqFNSImsBkhtGYISFnQxQnM6Mu57STU=";
   };
 
   postPatch = ''
