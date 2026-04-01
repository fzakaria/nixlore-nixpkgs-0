From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] ifstate: 2.2.4 -> 2.2.5
Date: Wed, 01 Apr 2026 06:04:34 +0000
Message-ID: <505563.patch.ce0425c5fdbe@nixpkgs.nixlore.dev>
In-Reply-To: <505563@nixpkgs.nixlore.dev>
References: <505563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505563/commits/ce0425c5fdbee49c5ff3b157dc2208ce90b49a02
X-GitHub-Login: jdorel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 309765413ecdbb2c865c5e5fe7427b7df41fd6a0)
---
 pkgs/by-name/if/ifstate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index 427dc86ac190..ff3e3042b26c 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -13,12 +13,12 @@
 }:
 
 let
-  version = "2.2.4";
+  version = "2.2.5";
   src = fetchFromCodeberg {
     owner = "routerkit";
     repo = "ifstate";
     tag = version;
-    hash = "sha256-vxRzSZ/sb8n4itLTb+608DbuJ/jK1IIukCwxiBHimoE=";
+    hash = "sha256-KdOlKjs/Zv8TsCiMpA87gb7KKpl4Ohg512yiuNHcV9o=";
   };
   docs = stdenv.mkDerivation {
     pname = "ifstate-docs";
