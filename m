From: "Giuseppe Sorrentino" <glsorre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] container: 0.5.0 -> 0.6.0
Date: Fri, 07 Nov 2025 11:25:43 +0000
Message-ID: <459430.patch.6baf609dede0@nixpkgs.nixlore.dev>
In-Reply-To: <459430@nixpkgs.nixlore.dev>
References: <459430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459430/commits/6baf609dede096c81c4a05b8764fe17644fc03e9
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
