From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdktn-cli: 0.25.1 -> 0.25.2
Date: Mon, 07 Dec 2026 04:42:42 +0000
Message-ID: <598599.patch.2dc50e3e8adb@nixpkgs.nixlore.dev>
In-Reply-To: <598599@nixpkgs.nixlore.dev>
References: <598599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598599/commits/2dc50e3e8adb560e3d536458df55b7e799f25aff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdktn-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cd/cdktn-cli/package.nix b/pkgs/by-name/cd/cdktn-cli/package.nix
index 5202218ce3b6..f3715eebaaa8 100644
--- a/pkgs/by-name/cd/cdktn-cli/package.nix
+++ b/pkgs/by-name/cd/cdktn-cli/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdktn-cli";
-  version = "0.25.1";
+  version = "0.25.2";
 
   src = fetchFromGitHub {
     owner = "open-constructs";
     repo = "cdk-terrain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fozb1vf7lDc4pRwbdgy3o4wBTo9CwA/mBmyG+qHy2iA=";
+    hash = "sha256-SAGwaC1MwMJQeulWpdODaoYFheDPwZa1k3OYK6d3pRo=";
   };
 
   pnpmWorkspaces = [ "cdktn-cli..." ];
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     fetcherVersion = 3;
-    hash = "sha256-DJ7AyiPPvkRM8z+BBXllon0RdunED77HElg1/bVAC9g=";
+    hash = "sha256-VzT7a6xz/VAKkEOx6TkaO9TukO/ljPgDaqV1b2gG8L0=";
     pnpm = pnpm_10;
   };
 
