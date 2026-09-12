From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minikube: use tag as COMMIT
Date: Sat, 12 Sep 2026 10:24:54 +0000
Message-ID: <562550.patch.278b389e322c@nixpkgs.nixlore.dev>
In-Reply-To: <562550@nixpkgs.nixlore.dev>
References: <562550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562550/commits/278b389e322cd7acf24066bf4c6f2d4bd1480806
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minikube/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index af3206d413a1..b263bf13ff42 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -64,7 +64,7 @@ buildGoModule (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    make COMMIT=${finalAttrs.src.rev}
+    make COMMIT=${finalAttrs.src.tag}
 
     runHook postBuild
   '';
