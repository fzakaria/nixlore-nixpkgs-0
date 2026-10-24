From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pari: 2.17.3 -> 2.17.4
Date: Sat, 24 Oct 2026 20:03:22 +0000
Message-ID: <578481.patch.6d3303af2523@nixpkgs.nixlore.dev>
In-Reply-To: <578481@nixpkgs.nixlore.dev>
References: <578481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578481/commits/6d3303af25234fdd0d5de95100c4d6713a9dba1c
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pari/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pari/package.nix b/pkgs/by-name/pa/pari/package.nix
index 58bf0c87100f..d09ccf6b536d 100644
--- a/pkgs/by-name/pa/pari/package.nix
+++ b/pkgs/by-name/pa/pari/package.nix
@@ -15,7 +15,7 @@ assert withThread -> libpthread-stubs != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pari";
-  version = "2.17.3";
+  version = "2.17.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
       # old versions are at the url below
       "https://pari.math.u-bordeaux.fr/pub/pari/OLD/${lib.versions.majorMinor finalAttrs.version}/pari-${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-jZxPzVhMRo0n4PI8NoNlhyhEUglMSxxATCDEuBBGLcs=";
+    hash = "sha256-AmUdmcORAH04Sz+tvCCrxpFrdwNvnklsmenOhojKS1M=";
   };
 
   buildInputs = [
