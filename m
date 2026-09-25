From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcpdump: 4.99.6 -> 4.99.7
Date: Fri, 25 Sep 2026 21:25:12 +0000
Message-ID: <566965.patch.cdc46a7e0678@nixpkgs.nixlore.dev>
In-Reply-To: <566965@nixpkgs.nixlore.dev>
References: <566965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566965/commits/cdc46a7e067839aa6c6a4d50745bbd26cb28f523
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/the-tcpdump-group/tcpdump/blob/tcpdump-4.99/CHANGES
---
 pkgs/by-name/tc/tcpdump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcpdump/package.nix b/pkgs/by-name/tc/tcpdump/package.nix
index 9c7a2ba4c2ee..16bd57a4b607 100644
--- a/pkgs/by-name/tc/tcpdump/package.nix
+++ b/pkgs/by-name/tc/tcpdump/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tcpdump";
-  version = "4.99.6";
+  version = "4.99.7";
 
   src = fetchurl {
     url = "https://www.tcpdump.org/release/tcpdump-${finalAttrs.version}.tar.gz";
-    hash = "sha256-WDmSGg9n19j6PazZzUHkTInMuGfoptshbWJijH/RSwk=";
+    hash = "sha256-i+Nk4o07dF7xRZs4XNL0vA4eutel0uvfcAcdbJtbmlQ=";
   };
 
   postPatch = ''
