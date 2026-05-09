From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hx-lsp: 0.2.11 -> 0.3.0
Date: Sat, 09 May 2026 20:16:31 +0000
Message-ID: <518490.patch.392335f00937@nixpkgs.nixlore.dev>
In-Reply-To: <518490@nixpkgs.nixlore.dev>
References: <518490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518490/commits/392335f00937948841dde11a18877b084a9f5e34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hx/hx-lsp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hx/hx-lsp/package.nix b/pkgs/by-name/hx/hx-lsp/package.nix
index 3d2a23d3883c..65a837577621 100644
--- a/pkgs/by-name/hx/hx-lsp/package.nix
+++ b/pkgs/by-name/hx/hx-lsp/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hx-lsp";
-  version = "0.2.11";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "erasin";
     repo = "hx-lsp";
     tag = finalAttrs.version;
-    hash = "sha256-wTilbEK3BZehklAd+3SS2tW/vc8WEeMPUsYdDVRC/Ho=";
+    hash = "sha256-EsyGOIPRE39tPWzybcFLNymb+n9ZCdK/zyOgPYOHf+8=";
   };
 
-  cargoHash = "sha256-dcGInrfWftClvzrxYZvrazm+IWWRfOZmxDJPKwu7GwM=";
+  cargoHash = "sha256-fR5KUm1o10xHrwBv5pPWYe5hpGOp4QKoHZ2dQYlhDCY=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   meta = {
