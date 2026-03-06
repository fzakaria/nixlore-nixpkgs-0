From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doge: 3.9.0 -> 3.9.2
Date: Fri, 06 Mar 2026 20:59:54 +0000
Message-ID: <497357.patch.f55d84973cca@nixpkgs.nixlore.dev>
In-Reply-To: <497357@nixpkgs.nixlore.dev>
References: <497357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497357/commits/f55d84973ccaf949d364e5244a186480bf48a626
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.9.2 is functionally the same as 3.9.0
but it prevents r-ryantm from trying to update to 3.9.1
see https://github.com/NixOS/nixpkgs/pull/493917#issuecomment-3962269649
closes https://github.com/NixOS/nixpkgs/pull/496965
---
 pkgs/by-name/do/doge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/doge/package.nix b/pkgs/by-name/do/doge/package.nix
index 83b5ee893048..b7317256e30a 100644
--- a/pkgs/by-name/do/doge/package.nix
+++ b/pkgs/by-name/do/doge/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "doge";
-  version = "3.9.0";
+  version = "3.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Olivia5k";
     repo = "doge";
-    tag = finalAttrs.version;
-    hash = "sha256-aJ1SFehjKiSc7osf5BOB1xjDnrkVXp37PQ5bNpbv1Mk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I/wvwl+I6qclFSGlIIXexyw6ADs9+/MdI4PAb07QwGA=";
   };
 
   build-system = [ python3Packages.hatchling ];
