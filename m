From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastjet: 3.5.1 -> 3.5.3
Date: Mon, 26 Oct 2026 14:11:27 +0000
Message-ID: <579241.patch.5cb815bb491d@nixpkgs.nixlore.dev>
In-Reply-To: <579241@nixpkgs.nixlore.dev>
References: <579241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579241/commits/5cb815bb491d0343f58acb44c1e222c30f7f319f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastjet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastjet/package.nix b/pkgs/by-name/fa/fastjet/package.nix
index 565075e7c622..329f0bcfe132 100644
--- a/pkgs/by-name/fa/fastjet/package.nix
+++ b/pkgs/by-name/fa/fastjet/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastjet";
-  version = "3.5.1";
+  version = "3.5.3";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://fastjet.fr/repo/fastjet-${finalAttrs.version}.tar.gz";
-    hash = "sha256-mkFUFj5yBB3uP93pyyToFGJeF4CRqHNKatU3XlNxtCM=";
+    hash = "sha256-J5zOOOa6AYEbLxkT5YLlDDhFrPaOl/kkE+1FrEu43pw=";
   };
 
   postPatch = ''
