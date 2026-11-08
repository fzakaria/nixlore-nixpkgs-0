From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wmbusmeters: 3.1.0 -> 3.1.1
Date: Sun, 08 Nov 2026 15:54:12 +0000
Message-ID: <584982.patch.eb973d7df64e@nixpkgs.nixlore.dev>
In-Reply-To: <584982@nixpkgs.nixlore.dev>
References: <584982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584982/commits/eb973d7df64e923ea0a8c033d7a62b104640ec77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmbusmeters/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wm/wmbusmeters/package.nix b/pkgs/by-name/wm/wmbusmeters/package.nix
index b5645999fbd2..73a029a80575 100644
--- a/pkgs/by-name/wm/wmbusmeters/package.nix
+++ b/pkgs/by-name/wm/wmbusmeters/package.nix
@@ -20,13 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "wmbusmeters";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "wmbusmeters";
     repo = "wmbusmeters";
     tag = "${finalAttrs.version}";
-    hash = "sha256-Gvd9zQiBjMx7uThb+OKUa2wyPtsWmGb06MHxy7YkSmM=";
+    hash = "sha256-CbI1gjTq6SNN0jf+FDkTYzKK1Hcg5RdCLbijwTe2vp4=";
 
     # need to fetch revision from git
     leaveDotGit = true;
