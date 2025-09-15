From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfcrack: 0.20 -> 0.21
Date: Mon, 15 Sep 2025 00:49:06 +0000
Message-ID: <443032.patch.35908b4c2489@nixpkgs.nixlore.dev>
In-Reply-To: <443032@nixpkgs.nixlore.dev>
References: <443032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443032/commits/35908b4c2489e99814af24170386b87fffcce889
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfcrack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfcrack/package.nix b/pkgs/by-name/pd/pdfcrack/package.nix
index 659d9f1e5fcb..2ea8dd2e7f30 100644
--- a/pkgs/by-name/pd/pdfcrack/package.nix
+++ b/pkgs/by-name/pd/pdfcrack/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pdfcrack";
-  version = "0.20";
+  version = "0.21";
 
   src = fetchurl {
     url = "mirror://sourceforge/pdfcrack/pdfcrack/pdfcrack-${version}.tar.gz";
-    hash = "sha256-e4spsY/NXLmErrZA7gbt8J/t5HCbWcMv7k8thoYN5bQ=";
+    hash = "sha256-JvANSvy3C1g5BHvG9i5CUwc6xDe9tSbwHowEsiDpd2I=";
   };
 
   installPhase = ''
