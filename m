From: "Giuseppe Sorrentino" <uhpnou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: 0.6.0 -> 0.7.1
Date: Wed, 17 Dec 2025 17:50:03 +0000
Message-ID: <471730.patch.17cc5ea2a4c6@nixpkgs.nixlore.dev>
In-Reply-To: <471730@nixpkgs.nixlore.dev>
References: <471730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471730/commits/17cc5ea2a4c61c2d187459925e8d42c6fd9f84c7
X-GitHub-Login: glsorre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/container/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index 68ab9fb6a6eb..fe51e62cac5c 100644
--- a/pkgs/by-name/co/container/package.nix
+++ b/pkgs/by-name/co/container/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "container";
-  version = "0.6.0";
+  version = "0.7.1";
 
   src = fetchurl {
-    url = "https://github.com/apple/container/releases/download/${finalAttrs.version}/container-${finalAttrs.version}-installer-signed.pkg";
-    hash = "sha256-RGL6a8EY+rOC5Er9zHfbMrYHQY4LyApOUPcFP1haOGY=";
+    url = "https://github.com/apple/container/releases/download/${finalAttrs.version}/container-installer-signed.pkg";
+    hash = "sha256-2rfh8OD0H5BQkJsnST886U2dyf4aedJvCQziJ9YTxnE=";
   };
 
   nativeBuildInputs = [
