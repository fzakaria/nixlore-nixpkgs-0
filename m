From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcu: 1.1.119 -> 1.1.128
Date: Fri, 08 May 2026 16:20:14 +0000
Message-ID: <518122.patch.d3dd6dd383af@nixpkgs.nixlore.dev>
In-Reply-To: <518122@nixpkgs.nixlore.dev>
References: <518122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518122/commits/d3dd6dd383aff20377d9ba344b6d9f795efde912
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bc/bcu/package.nix b/pkgs/by-name/bc/bcu/package.nix
index 5f6c6449c7cb..e96ab8cf142e 100644
--- a/pkgs/by-name/bc/bcu/package.nix
+++ b/pkgs/by-name/bc/bcu/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bcu";
-  version = "1.1.119";
+  version = "1.1.128";
 
   src = fetchFromGitHub {
     owner = "nxp-imx";
     repo = "bcu";
     tag = "bcu_${finalAttrs.version}";
-    hash = "sha256-GVnUkIoqHED/9c3Tr4M29DB+t6Q8OPDcxVWKNn/lU/8=";
+    hash = "sha256-8q9xJYEZfyC8ETNi3q8YQOtBGMmI4EQLp7LKxPaU65Q=";
   };
 
   patches = [ ./darwin-install.patch ];
