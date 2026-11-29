From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxcd: 2.10.0 -> 2.10.1
Date: Sun, 29 Nov 2026 15:56:08 +0000
Message-ID: <595096.patch.bd1a9921ef48@nixpkgs.nixlore.dev>
In-Reply-To: <595096@nixpkgs.nixlore.dev>
References: <595096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595096/commits/bd1a9921ef4841fdeb3312cd666da6ef04f08d7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxcd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index cebceb806e8c..5feeb5b01915 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -10,10 +10,10 @@
 }:
 
 let
-  version = "2.10.0";
-  srcHash = "sha256-BE8uDHDMaOOEFOb6UEIH8L5uzVKn/Eybf2fynLkD2Pc=";
-  vendorHash = "sha256-l/4P92/8tpBuQodAw6aHpGpm1sm/t0a605CUyVRdxKY=";
-  manifestsHash = "sha256-61BEm2D20+Ssczu72Wle80+5ZitHqRBnQshS8Ia+7Bg=";
+  version = "2.10.1";
+  srcHash = "sha256-pVuAZHQZM4vd8Hok8JnSJjCHnHOs03Tn3YLrEWohnLg=";
+  vendorHash = "sha256-QyxjzVJi7lvRiorh5LANXhhkBU24uElqY8xOBBrdJco=";
+  manifestsHash = "sha256-E8QSOo+IGUb1mV3p/VBBZ7JBXHKrBSzh5BZBjSzKLzc=";
 
   manifests = fetchzip {
     url = "https://github.com/fluxcd/flux2/releases/download/v${version}/manifests.tar.gz";
