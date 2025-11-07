From: "Giuseppe Sorrentino" <uhpnou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: 0.5.0 -> 0.6.0
Date: Fri, 07 Nov 2025 12:17:25 +0000
Message-ID: <459440.patch.a5d629f035cc@nixpkgs.nixlore.dev>
In-Reply-To: <459440@nixpkgs.nixlore.dev>
References: <459440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459440/commits/a5d629f035cc1fcb14e6bfaefc309e1a56d5a9d6
X-GitHub-Login: glsorre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/container/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index 5e489256da68..68ab9fb6a6eb 100644
--- a/pkgs/by-name/co/container/package.nix
+++ b/pkgs/by-name/co/container/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "container";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchurl {
     url = "https://github.com/apple/container/releases/download/${finalAttrs.version}/container-${finalAttrs.version}-installer-signed.pkg";
-    hash = "sha256-YDh6bIWUc1muXqEqy0Z6gvLZHr3MQwgsuBHGVNY1ZDg=";
+    hash = "sha256-RGL6a8EY+rOC5Er9zHfbMrYHQY4LyApOUPcFP1haOGY=";
   };
 
   nativeBuildInputs = [
