From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecs-agent: 1.108.2 -> 1.108.3
Date: Tue, 17 Nov 2026 03:08:17 +0000
Message-ID: <589293.patch.5700ebfd6a4e@nixpkgs.nixlore.dev>
In-Reply-To: <589293@nixpkgs.nixlore.dev>
References: <589293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589293/commits/5700ebfd6a4e7fde1e69ecb1d3c8c9539dab2950
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecs-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ec/ecs-agent/package.nix b/pkgs/by-name/ec/ecs-agent/package.nix
index a6855e61eabc..38082e1b04dd 100644
--- a/pkgs/by-name/ec/ecs-agent/package.nix
+++ b/pkgs/by-name/ec/ecs-agent/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "amazon-ecs-agent";
-  version = "1.108.2";
+  version = "1.108.3";
 
   src = fetchFromGitHub {
     rev = "v${finalAttrs.version}";
     owner = "aws";
     repo = "amazon-ecs-agent";
-    hash = "sha256-v1SCDx6lqP9upCEeoQHzSO7nYfV675Xh1CYfBzslyfU=";
+    hash = "sha256-yEmJnLKzqR7Dg2CN+QBOKZmEMzUsNsTSE6El/QfUbe0=";
   };
 
   vendorHash = null;
