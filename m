From: "backspace-phill" <mail@backspace-phill.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcrl2: 202507 -> 202607
Date: Wed, 18 Nov 2026 16:10:32 +0000
Message-ID: <589976.patch.42c9b523bed9@nixpkgs.nixlore.dev>
In-Reply-To: <589976@nixpkgs.nixlore.dev>
References: <589976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589976/commits/42c9b523bed9ab7f48f5fc676d65cbc5763fa7c9
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcrl2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcrl2/package.nix b/pkgs/by-name/mc/mcrl2/package.nix
index 1d86148ae72a..892323e850f1 100644
--- a/pkgs/by-name/mc/mcrl2/package.nix
+++ b/pkgs/by-name/mc/mcrl2/package.nix
@@ -12,13 +12,13 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "202507";
+  version = "202607";
   build_nr = "0";
   pname = "mcrl2";
 
   src = fetchurl {
     url = "https://www.mcrl2.org/download/release/mcrl2-${version}.${build_nr}.tar.gz";
-    hash = "sha256-Ur7GGXbYvVmrEUq/CTRyuVNLDHKfFrYHJibo0JvYhyM=";
+    hash = "sha256-s1kOKEWiTvChp+nPUf06I2bpoH7zQY4UonG+5QbS4ok=";
   };
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
