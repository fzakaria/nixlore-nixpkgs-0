From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroma: 2.27.0 -> 3.0.0
Date: Sat, 28 Nov 2026 08:43:01 +0000
Message-ID: <594502.patch.d64b095fded2@nixpkgs.nixlore.dev>
In-Reply-To: <594502@nixpkgs.nixlore.dev>
References: <594502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594502/commits/d64b095fded25305cac20c9cd7ec7ee33363116e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chroma/package.nix b/pkgs/by-name/ch/chroma/package.nix
index b16544b934cb..2328b3ca21fd 100644
--- a/pkgs/by-name/ch/chroma/package.nix
+++ b/pkgs/by-name/ch/chroma/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "chroma";
-  version = "2.27.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "alecthomas";
     repo = "chroma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iIu0FFAavXbma/LiKEDltvrGMYYd4uxSfHpNTrmN6aI=";
+    hash = "sha256-r7K0bjr7g4ljATKioj1QApPyoUS+L2w5pWNu25pyDos=";
   };
 
-  vendorHash = "sha256-B2TvCIBqgdTpQApmQkO2COIarqmgF9mhZ0HG5aFgVhY=";
+  vendorHash = "sha256-diejMB2Li7R/Uuhm/kd8+OcQHHqdAOdZe3FPVbjWl3U=";
 
   modRoot = "./cmd/chroma";
 
