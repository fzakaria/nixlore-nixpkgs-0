From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-review-conductor: 1.3.0 -> 2.0.0
Date: Sun, 06 Sep 2026 10:06:54 +0000
Message-ID: <560487.patch.95105366aac1@nixpkgs.nixlore.dev>
In-Reply-To: <560487@nixpkgs.nixlore.dev>
References: <560487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560487/commits/95105366aac1add5fb7821094e4a79393463e1a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-review-conductor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh-review-conductor/package.nix b/pkgs/by-name/gh/gh-review-conductor/package.nix
index 2efaa6c77a0d..e2ac288d3d91 100644
--- a/pkgs/by-name/gh/gh-review-conductor/package.nix
+++ b/pkgs/by-name/gh/gh-review-conductor/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gh-review-conductor";
-  version = "1.3.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "gh-tui-tools";
     repo = "gh-review-conductor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gNQmO+Sa9n+hfy5CBSPqSXhHTzZz8D1sLrNqs+z9Rx4=";
+    hash = "sha256-B6wjZoBGltfb/qsApzoPPFG1w1f7AyuCAvQVSVtkX4M=";
   };
 
   vendorHash = "sha256-xAOTSdyNRZDKDPnCrvaepBOTDrnHLEA53K5TBxkqbDM=";
