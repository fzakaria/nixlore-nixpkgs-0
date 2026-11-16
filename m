From: "airRnot1106" <62370527+airRnot1106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghqr: 0.6.1 -> 0.7.0
Date: Mon, 16 Nov 2026 04:31:36 +0000
Message-ID: <588889.patch.581ab7100fc4@nixpkgs.nixlore.dev>
In-Reply-To: <588889@nixpkgs.nixlore.dev>
References: <588889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588889/commits/581ab7100fc4c3b40fb04a52ed8e05394f130e3d
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gh/ghqr/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghqr/package.nix b/pkgs/by-name/gh/ghqr/package.nix
index 7b6e77d554d3..5d4af6cc2274 100644
--- a/pkgs/by-name/gh/ghqr/package.nix
+++ b/pkgs/by-name/gh/ghqr/package.nix
@@ -10,17 +10,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "ghqr";
-  version = "0.6.1";
+  version = "0.7.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "ghqr";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-QsUSfClRIRKq3OcbBOZEa783VTQnQ4xlqqjUg1MYdW8=";
+    hash = "sha256-LM9fPXK4Jb9p25/E1joWK2TaD3L1LaZIeMNrrjoG6/c=";
   };
 
-  vendorHash = "sha256-lhSCVrpU94DCuaTrQ5PGAQ+arheMqRMy3RWcL4sKCfM=";
+  vendorHash = "sha256-4iqK5lfk0xTXH3qLatbW/ncrAPdRoqZJimHdTNGPI80=";
+
+  __darwinAllowLocalNetworking = true;
 
   ldflags = [
     "-s"
