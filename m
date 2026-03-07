From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dblatex: fix pname misuse
Date: Sat, 07 Mar 2026 09:43:12 +0000
Message-ID: <497504.patch.b13b2893982b@nixpkgs.nixlore.dev>
In-Reply-To: <497504@nixpkgs.nixlore.dev>
References: <497504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497504/commits/b13b2893982b5d34f297735e3de9aa6e332a11c4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this actually created faulty code thus there are rebuilds
---
 pkgs/by-name/db/dblatex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/db/dblatex/package.nix b/pkgs/by-name/db/dblatex/package.nix
index 3bed1f8cc05f..2037ee28d19f 100644
--- a/pkgs/by-name/db/dblatex/package.nix
+++ b/pkgs/by-name/db/dblatex/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
   version = "0.3.12";
 
   src = fetchurl {
-    url = "mirror://sourceforge/dblatex/${pname}3-${version}.tar.bz2";
+    url = "mirror://sourceforge/dblatex/dblatex3-${version}.tar.bz2";
     sha256 = "0yd09nypswy3q4scri1dg7dr99d7gd6r2dwx0xm81l9f4y32gs0n";
   };
 
