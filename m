From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] redumper: 772 -> 773
Date: Mon, 23 Nov 2026 21:25:17 +0000
Message-ID: <592270.patch.b90cb083901e@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/b90cb083901e295c495a2df0f3e3776b74cec400
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index ffa7ec39a242..396c93f6c5ae 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -12,7 +12,7 @@
 
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
-  version = "772";
+  version = "773";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,11 +21,10 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "superg";
     repo = "redumper";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-CTxJ/ANhxDQeCMys/xTzv3VvW+Y7D72LLXEdMvEQojU=";
+    hash = "sha256-fYw2ShXyhQ1Urdj69pxRvfXLGS9Vwe3f7yWjqQwN5uE=";
   };
 
   patches = [
-    ./remove-macos-bundling.patch
   ];
 
   nativeBuildInputs = [
