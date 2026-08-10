From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nix-run: use fetchFromTangled
Date: Mon, 10 Aug 2026 12:14:54 +0000
Message-ID: <551110.patch.27237d4c5921@nixpkgs.nixlore.dev>
In-Reply-To: <551110@nixpkgs.nixlore.dev>
References: <551110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551110/commits/27237d4c5921e1233653902e702978b6464366a9
X-GitHub-Login: isabelroses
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
