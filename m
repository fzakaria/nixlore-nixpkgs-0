From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olivetin: 2025.10.24 -> 2025.10.27
Date: Tue, 28 Oct 2025 20:26:43 +0000
Message-ID: <456574.patch.c46eda40eacd@nixpkgs.nixlore.dev>
In-Reply-To: <456574@nixpkgs.nixlore.dev>
References: <456574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456574/commits/c46eda40eacd1d03e3cb67365207f733189fb68e
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/OliveTin/OliveTin/releases/tag/2025.10.27
Diff: https://github.com/OliveTin/OliveTin/compare/2025.10.24...2025.10.27
---
 pkgs/by-name/ol/olivetin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ol/olivetin/package.nix b/pkgs/by-name/ol/olivetin/package.nix
index 5b07c1029b34..511a3438fba2 100644
--- a/pkgs/by-name/ol/olivetin/package.nix
+++ b/pkgs/by-name/ol/olivetin/package.nix
@@ -86,13 +86,13 @@ buildGoModule (
 
   {
     pname = "olivetin";
-    version = "2025.10.24";
+    version = "2025.10.27";
 
     src = fetchFromGitHub {
       owner = "OliveTin";
       repo = "OliveTin";
       tag = finalAttrs.version;
-      hash = "sha256-JarySndKRjyY2zu8QAntx9xr4vnK7/fp/zz5ibOB+ok=";
+      hash = "sha256-iMfdOB2g1bNhkTaxuV9wUbslVmlKs+Ha5LL67IRgZm8=";
     };
 
     modRoot = "service";
