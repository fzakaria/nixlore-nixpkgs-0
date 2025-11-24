From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-view-secret: 0.15.0 -> 0.15.1
Date: Mon, 24 Nov 2025 23:10:04 +0000
Message-ID: <464729.patch.7fd05dab7e33@nixpkgs.nixlore.dev>
In-Reply-To: <464729@nixpkgs.nixlore.dev>
References: <464729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464729/commits/7fd05dab7e33e40d0d3966e12e5812fae4926c23
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b7bf496a7d34e9203227a99aee586804af42140a)
---
 pkgs/by-name/ku/kubectl-view-secret/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-view-secret/package.nix b/pkgs/by-name/ku/kubectl-view-secret/package.nix
index 529c31ff9804..226496f754dc 100644
--- a/pkgs/by-name/ku/kubectl-view-secret/package.nix
+++ b/pkgs/by-name/ku/kubectl-view-secret/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "kubectl-view-secret";
-  version = "0.15.0";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "elsesiy";
     repo = "kubectl-view-secret";
     rev = "v${version}";
-    hash = "sha256-MnXVPQGceVjX8IMZNyioecmczv+mx+feCP29zfmLTf0=";
+    hash = "sha256-JFVW/k+TMsIo24zBqjtpoei6YRW/rgwu0qFEHvZbc1c=";
   };
 
-  vendorHash = "sha256-Qil2orjyjv2w7QbbVqVmsOW/TtCK6hHOIPtRZnL0V6k=";
+  vendorHash = "sha256-WgIDyj3zZK1scXarlVA82FP3FdJs5jSR88OBJhyeWls=";
 
   subPackages = [ "./cmd/" ];
 
