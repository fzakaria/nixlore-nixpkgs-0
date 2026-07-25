From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubports-pdk: 0-unstable-2026-02-20 -> 0-unstable-2026-07-23
Date: Sat, 25 Jul 2026 05:51:14 +0000
Message-ID: <545508.patch.4aa949058b98@nixpkgs.nixlore.dev>
In-Reply-To: <545508@nixpkgs.nixlore.dev>
References: <545508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545508/commits/4aa949058b98774e13502ba5de88f813f2075d96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubports-pdk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ub/ubports-pdk/package.nix b/pkgs/by-name/ub/ubports-pdk/package.nix
index e6e4a19374ac..a298d520441d 100644
--- a/pkgs/by-name/ub/ubports-pdk/package.nix
+++ b/pkgs/by-name/ub/ubports-pdk/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ubports-pdk";
-  version = "0-unstable-2026-02-20";
+  version = "0-unstable-2026-07-23";
 
   src = fetchFromGitHub {
     owner = "ubports";
     repo = "ubports-pdk";
-    rev = "b0c0832167a4cd7d9db6fd47475e6c71143a7b89";
-    hash = "sha256-c5+v5RDADJO6gJvzI2j8LXtF1JDEYaLJWYMS/ndcFYo=";
+    rev = "c9a85c691589029ba4b256dd78b430301facc7ba";
+    hash = "sha256-GhZo6xml8Rw41tRUIU0B0KsyDgn8DMtchcVVf3g6E+4=";
   };
 
   strictDeps = true;
