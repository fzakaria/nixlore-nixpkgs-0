From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nsd: 4.15.1 -> 4.15.2
Date: Wed, 02 Sep 2026 16:36:08 +0000
Message-ID: <559204.patch.0d0730957ee6@nixpkgs.nixlore.dev>
In-Reply-To: <559204@nixpkgs.nixlore.dev>
References: <559204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559204/commits/0d0730957ee66aae508c884c63fa96e869631a5c
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash was converted from the one mentioned on the upstream release
at https://github.com/NLnetLabs/nsd/releases/tag/NSD_4_15_2_REL:
bb4d57753c2cc2a641c92dab1021016d25fb4b972920bf4f0bbb8c40c1a9cce2.
---
 pkgs/by-name/ns/nsd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
index 8df9ab8cf2b0..9ed08e0d8602 100644
--- a/pkgs/by-name/ns/nsd/package.nix
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -33,11 +33,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nsd";
-  version = "4.15.1";
+  version = "4.15.2";
 
   src = fetchurl {
     url = "https://www.nlnetlabs.nl/downloads/nsd/nsd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-zkHhMxfTXXpbPzRgVIdCk5GkHsp3sgBu3RHpRTQyxgk=";
+    hash = "sha256-u01XdTwswqZByS2rECEBbSX7S5cpIL9PC7uMQMGpzOI=";
   };
 
   nativeBuildInputs = [
