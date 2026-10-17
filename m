From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peazip: 11.3.0 -> 11.4.0
Date: Sat, 17 Oct 2026 08:23:15 +0000
Message-ID: <575173.patch.96e960e2e9d6@nixpkgs.nixlore.dev>
In-Reply-To: <575173@nixpkgs.nixlore.dev>
References: <575173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575173/commits/96e960e2e9d695faab687ea91b9e55c7824dae7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peazip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index 7a3b72f888e0..9d689f46d949 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "peazip";
-  version = "11.3.0";
+  version = "11.4.0";
 
   src = fetchFromGitHub {
     owner = "peazip";
     repo = "peazip";
     rev = finalAttrs.version;
-    hash = "sha256-NeFfXFsDYpRHPrIZGkJMvplYxsTw+QzQ33TJzgyDZ+c=";
+    hash = "sha256-PC5dD+/f598911FgxlftXH7FLpYaI0sjuQYpIyneYHs=";
   };
   sourceRoot = "${finalAttrs.src.name}/peazip-sources";
 
