From: =?utf-8?q?David_L=C3=B3pez?= <hola@devel0pez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysail: 0.6.6 -> 0.7.0
Date: Tue, 04 Aug 2026 18:52:39 +0000
Message-ID: <549250.patch.932ae346a87f@nixpkgs.nixlore.dev>
In-Reply-To: <549250@nixpkgs.nixlore.dev>
References: <549250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549250/commits/932ae346a87fb4c5397867592f3231a17294da2a
X-GitHub-Login: davidlghellin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysail/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pysail/default.nix b/pkgs/development/python-modules/pysail/default.nix
index 85970bf56c5b..0a18a1fbc72c 100644
--- a/pkgs/development/python-modules/pysail/default.nix
+++ b/pkgs/development/python-modules/pysail/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysail";
-  version = "0.6.6";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lakehq";
     repo = "sail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DpkoC7uShuReOBN5tjvcCSH1LH/e+fj3gp47idsEGEg=";
+    hash = "sha256-dNR2u3YuSkCtPEvJ4tFNLyPvMOSDKmv35dZxRSl44Eg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname src version;
-    hash = "sha256-byjxrJN+Q+Rn3pq/FWXxzheZyUs+aoTvfileahqinuA=";
+    hash = "sha256-ArXcrMmcsCvo/gIId3xplmD5Kw43rsDl3AWifzBGmIU=";
   };
 
   # The `generate-import-lib` PyO3 feature only matters when building Windows
