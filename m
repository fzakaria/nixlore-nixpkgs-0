From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yamlscript: 0.3.7 -> 0.3.8
Date: Mon, 07 Dec 2026 20:42:22 +0000
Message-ID: <598921.patch.2d605f9a3bc0@nixpkgs.nixlore.dev>
In-Reply-To: <598921@nixpkgs.nixlore.dev>
References: <598921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598921/commits/2d605f9a3bc04c8ac62d07bec28ea24ca18b7fcd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yamlscript/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yamlscript/package.nix b/pkgs/by-name/ya/yamlscript/package.nix
index 04f1944c5996..bc71992dc68b 100644
--- a/pkgs/by-name/ya/yamlscript/package.nix
+++ b/pkgs/by-name/ya/yamlscript/package.nix
@@ -6,11 +6,11 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "yamlscript";
-  version = "0.3.7";
+  version = "0.3.8";
 
   src = fetchurl {
     url = "https://github.com/yaml/yamlscript/releases/download/${finalAttrs.version}/yamlscript.cli-${finalAttrs.version}-standalone.jar";
-    hash = "sha256-HSP4u0sq1JyqgecpzA8mAyFquDXEBhXQUEJC9zjmyWY=";
+    hash = "sha256-og29c1r+BeCm1xmlbvVj+ikX6aYJuvRVBjng7r88l3Y=";
   };
 
   extraNativeImageBuildArgs = [
