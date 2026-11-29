From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemacrawler: 18.0.3 -> 18.0.5
Date: Sun, 29 Nov 2026 05:26:06 +0000
Message-ID: <594892.patch.4fa367664668@nixpkgs.nixlore.dev>
In-Reply-To: <594892@nixpkgs.nixlore.dev>
References: <594892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594892/commits/4fa3676646687399be3d3c748363bcc82b20a154
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemacrawler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/schemacrawler/package.nix b/pkgs/by-name/sc/schemacrawler/package.nix
index 557cbc958db6..51d800993e5f 100644
--- a/pkgs/by-name/sc/schemacrawler/package.nix
+++ b/pkgs/by-name/sc/schemacrawler/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schemacrawler";
-  version = "18.0.3";
+  version = "18.0.5";
 
   src = fetchzip {
     url = "https://github.com/schemacrawler/SchemaCrawler/releases/download/v${finalAttrs.version}/schemacrawler-${finalAttrs.version}-bin.zip";
-    hash = "sha256-x0xFRaarOUQ1uSREnWwql0LMdXBVGAHZsT/QXf1Rfak=";
+    hash = "sha256-bKlgghmNIdUHHjSPxJHzws/W0Wr1tl6/cJF22trsqwc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
