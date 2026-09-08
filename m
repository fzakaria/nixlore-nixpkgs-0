From: "mate.magyar" <mate@barrow099.hu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad_2_0: 2.0.0 -> 2.0.5
Date: Tue, 08 Sep 2026 12:33:57 +0000
Message-ID: <561245.patch.e0c63d3df389@nixpkgs.nixlore.dev>
In-Reply-To: <561245@nixpkgs.nixlore.dev>
References: <561245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561245/commits/e0c63d3df3895d37f5dc78ea7bf74532fbc5d286
X-GitHub-Login: mate-re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: mate.magyar <mate@barrow099.hu>
---
 pkgs/applications/networking/cluster/nomad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index 6076f4fedd42..cfce2cdc60f9 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -83,7 +83,7 @@ rec {
 
   nomad_2_0 = generic {
     buildGoModule = buildGo126Module;
-    version = "2.0.0";
+    version = "2.0.5";
     hash = "sha256-5rCAcOXWQ6g2iK1d5wy/a/DZQC2xwwdpI1SscDX98C8=";
     vendorHash = "sha256-3/H7QgVOHtaUs6BOF7ATVgrA0cfNBbm940Axrvq2bKU=";
     license = lib.licenses.bsl11;
