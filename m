From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] acme-proxy: 0.6.0 -> 0.6.1
Date: Sun, 04 Oct 2026 01:34:37 +0000
Message-ID: <570017.patch.4b451022ceea@nixpkgs.nixlore.dev>
In-Reply-To: <570017@nixpkgs.nixlore.dev>
References: <570017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570017/commits/4b451022ceea1920a6570309cf7f8baa668eb117
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/acme-proxy/package.nix b/pkgs/by-name/ac/acme-proxy/package.nix
index a5af774392c5..064eb2c52ec1 100644
--- a/pkgs/by-name/ac/acme-proxy/package.nix
+++ b/pkgs/by-name/ac/acme-proxy/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "acme-proxy";
-  version = "0.6.0";
+  version = "0.6.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "acme-proxy";
     repo = "acme-proxy";
     tag = finalAttrs.version;
-    hash = "sha256-gSA312ktr1/kcSD7jGsLqcUGQsczyFOx1y5REZIvNYk=";
+    hash = "sha256-SbGL5fCR7rnXhbW+rKTN5X1nNZ67soAp53TC/jOvvlw=";
   };
 
-  cargoHash = "sha256-VcWcUvu405tGtyEGwSimE1pIih8bR2IHq5wcIILYsok=";
+  cargoHash = "sha256-CyS009yrvlzSLpI7CeQT9JPTBHgQqg9X838MeyQ8zZo=";
 
   nativeBuildInputs = [ installShellFiles ];
 
