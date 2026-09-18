From: "Jochen Schalanda" <jochen@schalanda.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniwm: 0.6.8 -> 0.7.1
Date: Fri, 18 Sep 2026 09:33:58 +0000
Message-ID: <564504.patch.8f635e487e02@nixpkgs.nixlore.dev>
In-Reply-To: <564504@nixpkgs.nixlore.dev>
References: <564504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564504/commits/8f635e487e02b47b0ce16b01cf9bc5145e8d1beb
X-GitHub-Login: joschi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omniwm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
index 3a77c1e3af04..fe8cb410e13f 100644
--- a/pkgs/by-name/om/omniwm/package.nix
+++ b/pkgs/by-name/om/omniwm/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "omniwm";
-  version = "0.6.8";
+  version = "0.7.1";
 
   src = fetchurl {
     url = "https://github.com/OmniNull/OmniWM/releases/download/v${finalAttrs.version}/OmniWM-v${finalAttrs.version}.zip";
-    hash = "sha256-CCOWPIpcO96FT3/dA82MJcRCGkC9b3SETyyPfBaiZ2U=";
+    hash = "sha256-cTXVIMBf1wEt6Mm3WgvZbT+/rYERvie7XDACtgz3YWI=";
   };
 
   sourceRoot = "OmniWM.app";
