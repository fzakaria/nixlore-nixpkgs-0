From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifstate: 2.2.6 -> 2.3.0
Date: Mon, 11 May 2026 21:36:01 +0000
Message-ID: <519157.patch.dae9fb67bc15@nixpkgs.nixlore.dev>
In-Reply-To: <519157@nixpkgs.nixlore.dev>
References: <519157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519157/commits/dae9fb67bc15bbd38683bc9dd5bacc3efd6b4ed4
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/routerkit/ifstate/compare/2.2.6...2.3.0

Changelog: https://codeberg.org/liske/ifstate/src/tag/2.3.0/CHANGELOG.md
---
 pkgs/by-name/if/ifstate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index a1d813320f36..13f092217138 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -13,12 +13,12 @@
 }:
 
 let
-  version = "2.2.6";
+  version = "2.3.0";
   src = fetchFromCodeberg {
     owner = "routerkit";
     repo = "ifstate";
     tag = version;
-    hash = "sha256-23WFKJUFYw+BZFzHXR5Vjx7Dd33CXua2u+GZV/b1K9E=";
+    hash = "sha256-qJdWoe9hbLMmyaaK7m+NzU3415KavbBkHJdFPhmlOnY=";
   };
   docs = stdenv.mkDerivation {
     pname = "ifstate-docs";
