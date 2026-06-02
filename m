From: "Jan Roehrich" <jan.roehrich@vcluster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcluster: 0.33.2 -> 0.34.1
Date: Tue, 02 Jun 2026 19:05:11 +0000
Message-ID: <527257.patch.38d55813ff53@nixpkgs.nixlore.dev>
In-Reply-To: <527257@nixpkgs.nixlore.dev>
References: <527257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527257/commits/38d55813ff53eba94d44a13eb6d09e0535f0d46d
X-GitHub-Login: roehrijn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/loft-sh/vcluster/releases/tag/v0.34.1
---
 pkgs/by-name/vc/vcluster/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
index f222fb9843db..216e5b799ed9 100644
--- a/pkgs/by-name/vc/vcluster/package.nix
+++ b/pkgs/by-name/vc/vcluster/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "vcluster";
-  version = "0.33.2";
+  version = "0.34.1";
 
   src = fetchFromGitHub {
     owner = "loft-sh";
     repo = "vcluster";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-17nJa4xM4+D1v85x2rHFtGU0C+Gi8nph7Q8JRHYXBP4=";
+    hash = "sha256-sjpijDrh86dAOqKW+wPPcPRLNZNyfQTxhkAO335BxPM=";
   };
 
   vendorHash = null;
