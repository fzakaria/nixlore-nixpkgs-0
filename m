From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minikube: add bddvlpr as maintainer
Date: Sat, 12 Sep 2026 10:24:55 +0000
Message-ID: <562550.patch.089348a34297@nixpkgs.nixlore.dev>
In-Reply-To: <562550@nixpkgs.nixlore.dev>
References: <562550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562550/commits/089348a34297cba7cc1a4136b34b0f3ca28dfd80
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minikube/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index b263bf13ff42..92cd4d2a7b86 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -118,6 +118,7 @@ buildGoModule (finalAttrs: {
       vdemeester
       atkinschang
       Chili-Man
+      bddvlpr
     ];
   };
 })
