From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omada-software-controller: 6.3.0.45 -> 6.3.0.112
Date: Sat, 28 Nov 2026 17:04:19 +0000
Message-ID: <594636.patch.cd643493b7c4@nixpkgs.nixlore.dev>
In-Reply-To: <594636@nixpkgs.nixlore.dev>
References: <594636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594636/commits/cd643493b7c43f180a75e348dedfe38a4af7e0ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omada-software-controller/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omada-software-controller/package.nix b/pkgs/by-name/om/omada-software-controller/package.nix
index 300693260264..9d356d140090 100644
--- a/pkgs/by-name/om/omada-software-controller/package.nix
+++ b/pkgs/by-name/om/omada-software-controller/package.nix
@@ -36,11 +36,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "omada-software-controller";
-  version = "6.3.0.45";
+  version = "6.3.0.112";
 
   src = fetchurl {
-    url = "https://static.tp-link.com/upload/software/2026/202609/20260904/Omada_Network_Application_v6.3.0.45_linux_x64_20260903171900.tar.gz";
-    hash = "sha256-2t9+GH+ishiSo/Jkda4VNg9B1k9XinDwgB0q4Z2p62o=";
+    url = "https://static.tp-link.com/upload/software/2026/202611/20261125/Omada_Network_Application_v6.3.0.112_linux_x64_20261111091118.tar.gz";
+    hash = "sha256-OdaZL4Rq7zrV9oQrocrEXQcvsmErAOHoItoNi+YGpWw=";
   };
 
   __structuredAttrs = true;
