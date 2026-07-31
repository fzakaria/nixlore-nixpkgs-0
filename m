From: "Holiu618" <165534185+Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocketbase: 0.39.9 -> 0.39.10
Date: Fri, 31 Jul 2026 17:23:30 +0000
Message-ID: <547837.patch.866148c1e1e8@nixpkgs.nixlore.dev>
In-Reply-To: <547837@nixpkgs.nixlore.dev>
References: <547837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547837/commits/866148c1e1e8bc0cbb20d1f5f7210a7b395f3e82
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocketbase/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pocketbase/package.nix b/pkgs/by-name/po/pocketbase/package.nix
index d0af359c3d8e..0a77b2d158da 100644
--- a/pkgs/by-name/po/pocketbase/package.nix
+++ b/pkgs/by-name/po/pocketbase/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pocketbase";
-  version = "0.39.9";
+  version = "0.39.10";
 
   src = fetchFromGitHub {
     owner = "pocketbase";
     repo = "pocketbase";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-owOE7rEP2junyzLsECv+Qf4z6mq2dJu5R0XR0oCIMo8=";
+    hash = "sha256-NNmKH1SSXsMX3XtL/V7W3rWSpP19+HyWt8SQDgcF/6s=";
   };
 
-  vendorHash = "sha256-jA/MazIBK2iJUI7fd/oRsXyC4HSnfh7iyB5xHLnZRYs=";
+  vendorHash = "sha256-bumpfn1AQ51Vz8sO3RLn500l76GwV9im5VPIItf37aU=";
 
   # This is the released subpackage from upstream repo
   subPackages = [ "examples/base" ];
