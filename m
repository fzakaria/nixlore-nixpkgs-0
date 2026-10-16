From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmium: 0.0.42-alpha -> 0.1.2
Date: Fri, 16 Oct 2026 14:51:31 +0000
Message-ID: <574865.patch.413cc5cc0e64@nixpkgs.nixlore.dev>
In-Reply-To: <574865@nixpkgs.nixlore.dev>
References: <574865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574865/commits/413cc5cc0e64443ede330baf4ef2c58d2d2cc08c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
index 1ce500cd6955..d4e3da6b2efe 100644
--- a/pkgs/by-name/os/osmium/package.nix
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -32,11 +32,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osmium";
-  version = "0.0.42-alpha";
+  version = "0.1.2";
 
   src = fetchurl {
     url = "https://updater.osmium.chat/Osmium-${finalAttrs.version}-x64.tar.gz";
-    hash = "sha256-AI9hrCHa0gfI/m7zGUzAagyypgfKSgm2cVnn9LH1I0g=";
+    hash = "sha256-SKuC7pCK2g400h++22upl+Z1Ux4qVEoPk5XxcSmuDoA=";
   };
 
   nativeBuildInputs = [
