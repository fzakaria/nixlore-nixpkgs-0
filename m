From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemacrawler: 18.0.1 -> 18.0.3
Date: Tue, 17 Nov 2026 14:56:02 +0000
Message-ID: <589547.patch.808ff0a29f4e@nixpkgs.nixlore.dev>
In-Reply-To: <589547@nixpkgs.nixlore.dev>
References: <589547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589547/commits/808ff0a29f4e7375364c77a63cff499e27e909b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemacrawler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/schemacrawler/package.nix b/pkgs/by-name/sc/schemacrawler/package.nix
index 13a4e0c0de9f..557cbc958db6 100644
--- a/pkgs/by-name/sc/schemacrawler/package.nix
+++ b/pkgs/by-name/sc/schemacrawler/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schemacrawler";
-  version = "18.0.1";
+  version = "18.0.3";
 
   src = fetchzip {
     url = "https://github.com/schemacrawler/SchemaCrawler/releases/download/v${finalAttrs.version}/schemacrawler-${finalAttrs.version}-bin.zip";
-    hash = "sha256-eo5AfHwtziw5J0HevPceCkVcDV3UN/r/QZqjXFg+FdM=";
+    hash = "sha256-x0xFRaarOUQ1uSREnWwql0LMdXBVGAHZsT/QXf1Rfak=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
