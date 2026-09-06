From: "Jochen Schalanda" <jochen@schalanda.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniwm: 0.6.3 -> 0.6.7
Date: Sun, 06 Sep 2026 20:09:07 +0000
Message-ID: <560669.patch.a26070cd63d3@nixpkgs.nixlore.dev>
In-Reply-To: <560669@nixpkgs.nixlore.dev>
References: <560669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560669/commits/a26070cd63d34adea2e3e93991a11bb340370fcf
X-GitHub-Login: joschi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omniwm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
index 5051dff86ae6..141302dbe40e 100644
--- a/pkgs/by-name/om/omniwm/package.nix
+++ b/pkgs/by-name/om/omniwm/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "omniwm";
-  version = "0.6.3";
+  version = "0.6.7";
 
   src = fetchurl {
     url = "https://github.com/BarutSRB/OmniWM/releases/download/v${finalAttrs.version}/OmniWM-v${finalAttrs.version}.zip";
-    hash = "sha256-rDRDQYOUxvntH5mA1EoXa6LPeqV2zN3OpnaD+eHOLiU=";
+    hash = "sha256-sg5vshasrk4uv5P2YkSIt1VTlE6rHV4vdv+hirT26Gg=";
   };
 
   sourceRoot = "OmniWM.app";
