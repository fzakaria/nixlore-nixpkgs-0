From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trdl-client: 0.12.3 -> 0.13.0
Date: Tue, 28 Jul 2026 18:55:33 +0000
Message-ID: <546788.patch.52a4f7250c44@nixpkgs.nixlore.dev>
In-Reply-To: <546788@nixpkgs.nixlore.dev>
References: <546788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546788/commits/52a4f7250c443f21d1d7d661a2b9ca10906bf15c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trdl-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trdl-client/package.nix b/pkgs/by-name/tr/trdl-client/package.nix
index b20be5006acd..7a464b668b0a 100644
--- a/pkgs/by-name/tr/trdl-client/package.nix
+++ b/pkgs/by-name/tr/trdl-client/package.nix
@@ -6,18 +6,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "trdl-client";
-  version = "0.12.3";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "trdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RKFfljYRVEmfGTX3kqmSm6SDz5i3v0mX/bnSSPj8/ZI=";
+    hash = "sha256-h7L8oe8SbXa0PSAizxpUfkyXW9pm9AX1A7+OkyDZugg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/client";
 
-  vendorHash = "sha256-veSgWyk1ytHRNHuuZJBV+1rqGDsdEb01CImm+EexFCk=";
+  vendorHash = "sha256-x4P9/BKS+tSHs2/DzeJ3qixs+nsJZOw9dXlQd3LmDNM=";
 
   subPackages = [ "cmd/trdl" ];
 
