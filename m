From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scip: 0.7.1 -> 0.8.1
Date: Tue, 02 Jun 2026 10:04:19 +0000
Message-ID: <527075.patch.a9d6a6523cc1@nixpkgs.nixlore.dev>
In-Reply-To: <527075@nixpkgs.nixlore.dev>
References: <527075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527075/commits/a9d6a6523cc100b8f7b7b9771883b008b3937871
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scip/package.nix b/pkgs/by-name/sc/scip/package.nix
index 63dc3cecd667..7db87cf51fc2 100644
--- a/pkgs/by-name/sc/scip/package.nix
+++ b/pkgs/by-name/sc/scip/package.nix
@@ -10,16 +10,16 @@
 
 buildGo125Module (finalAttrs: {
   pname = "scip";
-  version = "0.7.1";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "sourcegraph";
     repo = "scip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lpzGrTvWUXUFfmyn5z4rsqJEcAOA8D1qfN1assRAdn4=";
+    hash = "sha256-VdlOiIU36jXkxIXcC6qVM4g7RvRn7shTgXV5E7PM52M=";
   };
 
-  vendorHash = "sha256-ARfsSW/d2bb4Lp6hedSmMerr3LrkuTfUCi569hI6eYY=";
+  vendorHash = "sha256-dDPcCOpsNGKLpkvsQh0QZb4aiQcoQGYJYhpuYdW3Du0=";
 
   subPackages = [ "cmd/scip" ];
 
