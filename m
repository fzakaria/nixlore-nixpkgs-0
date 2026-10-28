From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libloot: 0.29.6 -> 0.29.8
Date: Wed, 28 Oct 2026 06:45:15 +0000
Message-ID: <579945.patch.e9c2e4f35bd5@nixpkgs.nixlore.dev>
In-Reply-To: <579945@nixpkgs.nixlore.dev>
References: <579945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579945/commits/e9c2e4f35bd5cb6d87243ba3bc1b961283f562ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libloot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libloot/package.nix b/pkgs/by-name/li/libloot/package.nix
index f41c9f180573..74957edf8af2 100644
--- a/pkgs/by-name/li/libloot/package.nix
+++ b/pkgs/by-name/li/libloot/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libloot";
-  version = "0.29.6";
+  version = "0.29.8";
 
   outputs = [
     "out"
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "loot";
     repo = "libloot";
     tag = finalAttrs.version;
-    hash = "sha256-Pz13z0uQfTeo47NJORfZ8n8ucqZdoLVGNIsrf2+OOGA=";
+    hash = "sha256-zJ9KZViuo5TdmgQP99V+4Ext0wIP68KWC3jsXe3a3Gk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-IQowGdrol/JFoh+hGfhwoJ2FumkvbuZsp8Xx/V2hFdw=";
+    hash = "sha256-PLxZWuCfmBX1gsYDSyiX//MfLOxmpk3DEnl2jY6mw98=";
   };
 
   strictDeps = true;
