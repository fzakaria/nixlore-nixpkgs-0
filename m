From: "Jan Roehrich" <jan.roehrich@vcluster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcluster: 0.34.1 -> 0.35.1
Date: Sat, 04 Jul 2026 06:59:23 +0000
Message-ID: <538316.patch.dec91bb2f68c@nixpkgs.nixlore.dev>
In-Reply-To: <538316@nixpkgs.nixlore.dev>
References: <538316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538316/commits/dec91bb2f68c100be7e9cccfb1a9fed5c042ea2f
X-GitHub-Login: roehrijn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/loft-sh/vcluster/releases/tag/v0.35.1
---
 pkgs/by-name/vc/vcluster/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
index 216e5b799ed9..d8766e1674eb 100644
--- a/pkgs/by-name/vc/vcluster/package.nix
+++ b/pkgs/by-name/vc/vcluster/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "vcluster";
-  version = "0.34.1";
+  version = "0.35.1";
 
   src = fetchFromGitHub {
     owner = "loft-sh";
     repo = "vcluster";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sjpijDrh86dAOqKW+wPPcPRLNZNyfQTxhkAO335BxPM=";
+    hash = "sha256-31PGY6x+D0QJCS8VyTPS2AVEB/aw1hV/miijsqwpALI=";
   };
 
   vendorHash = null;
