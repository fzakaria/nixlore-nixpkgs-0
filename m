From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.graph-tool: 3.7 -> 3.8
Date: Wed, 23 Sep 2026 16:28:11 +0000
Message-ID: <566251.patch.4dfa4ad62f09@nixpkgs.nixlore.dev>
In-Reply-To: <566251@nixpkgs.nixlore.dev>
References: <566251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566251/commits/4dfa4ad62f09a26d0f22d218ef9b0ba8ad57716c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graph-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index a758465c7bb2..13ca2e980174 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -35,14 +35,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "graph-tool";
-  version = "3.7";
+  version = "3.8";
   pyproject = false;
 
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://downloads.skewed.de/graph-tool/graph-tool-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-oEupn8h0X0QPx326ygfaTQXNjUqW5qr6vfXFfjgJhn0=";
+    hash = "sha256-YnT7qbndwUW+pcau2iahiACRlKc4eKIfSev1NZuCwVA=";
   };
 
   postPatch =
