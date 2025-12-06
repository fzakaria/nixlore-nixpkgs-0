From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicode-idna: 16.0.0 -> 17.0.0
Date: Sat, 06 Dec 2025 12:15:39 +0000
Message-ID: <468394.patch.87a3fc44a63b@nixpkgs.nixlore.dev>
In-Reply-To: <468394@nixpkgs.nixlore.dev>
References: <468394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468394/commits/87a3fc44a63b302fa1f2af12a3e97afbb1253586
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-idna/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unicode-idna/package.nix b/pkgs/by-name/un/unicode-idna/package.nix
index a10c85849d5c..0f81cdfc380e 100644
--- a/pkgs/by-name/un/unicode-idna/package.nix
+++ b/pkgs/by-name/un/unicode-idna/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "unicode-idna";
-  version = "16.0.0";
+  version = "17.0.0";
 
   src = fetchurl {
-    url = "https://www.unicode.org/Public/idna/${finalAttrs.version}/IdnaMappingTable.txt";
-    hash = "sha256-bbLvTtNfOz3nTrwuAEBKlgf3bUmfV2uNQEPPFPHtF1w=";
+    url = "https://www.unicode.org/Public/${finalAttrs.version}/idna/IdnaMappingTable.txt";
+    hash = "sha256-h/BVBdwCb9sr/xYTK9xoqAFGdYNogqmisYRFQK0744I=";
   };
 
   dontUnpack = true;
