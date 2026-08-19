From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] nix-run: use fetchFromTangled
Date: Wed, 19 Aug 2026 10:13:42 +0000
Message-ID: <554240.patch.46c9e957a6b7@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/46c9e957a6b7417c2eb4f71ca6cf8be70268edd8
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-run/nix-run.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-run/nix-run.nix b/pkgs/by-name/ni/nix-run/nix-run.nix
index 6f4e1f3c9871..05f0a91b77a7 100644
--- a/pkgs/by-name/ni/nix-run/nix-run.nix
+++ b/pkgs/by-name/ni/nix-run/nix-run.nix
@@ -2,7 +2,7 @@
   mkDerivation,
   attoparsec,
   base,
-  fetchgit,
+  fetchFromTangled,
   filepath,
   hercules-ci-optparse-applicative,
   hpack,
@@ -15,8 +15,8 @@
 mkDerivation rec {
   pname = "nix-run";
   version = "0.1.0.0-alpha.2";
-  src = fetchgit {
-    url = "https://tangled.org/did:plc:mojgntlezho4qt7uvcfkdndg/nix-run";
+  src = fetchFromTangled {
+    did = "did:plc:jhj73bgwgby7m5sudz5jk6gb";
     tag = version;
     hash = "sha256-vnYD3N32H6eEPLis8eNlglXVY+guP5DDKCf2z7CLzwA=";
   };
