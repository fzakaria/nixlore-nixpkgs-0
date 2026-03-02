From: "Phillip" <psusemiehl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcrl2: 202407.1 -> 202507.0
Date: Mon, 02 Mar 2026 19:56:00 +0000
Message-ID: <495930.patch.47900887f869@nixpkgs.nixlore.dev>
In-Reply-To: <495930@nixpkgs.nixlore.dev>
References: <495930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495930/commits/47900887f869dcb91511d71928d6853db935df65
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcrl2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcrl2/package.nix b/pkgs/by-name/mc/mcrl2/package.nix
index cfc94fe5f9f8..0118eecc98a9 100644
--- a/pkgs/by-name/mc/mcrl2/package.nix
+++ b/pkgs/by-name/mc/mcrl2/package.nix
@@ -10,13 +10,13 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "202407";
-  build_nr = "1";
+  version = "202507";
+  build_nr = "0";
   pname = "mcrl2";
 
   src = fetchurl {
     url = "https://www.mcrl2.org/download/release/mcrl2-${version}.${build_nr}.tar.gz";
-    hash = "sha256-VhP9BFSujxYMcQVu6P6k6yiH2UUhCB3P+Pj+9Ir7x6s=";
+    hash = "sha256-Ur7GGXbYvVmrEUq/CTRyuVNLDHKfFrYHJibo0JvYhyM=";
   };
 
   nativeBuildInputs = [ cmake ];
