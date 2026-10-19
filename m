From: "Zain Kergaye" <zain@zkergaye.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] waypaper-engine: 3.1.1 -> 3.3.0
Date: Mon, 19 Oct 2026 02:02:21 +0000
Message-ID: <575821.patch.8931182214d7@nixpkgs.nixlore.dev>
In-Reply-To: <575821@nixpkgs.nixlore.dev>
References: <575821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575821/commits/8931182214d7e92ce8605b9590d6b92de6e713b8
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypaper-engine/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
index cd8b0ae7f888..d967e59b19f1 100644
--- a/pkgs/by-name/wa/waypaper-engine/package.nix
+++ b/pkgs/by-name/wa/waypaper-engine/package.nix
@@ -17,13 +17,13 @@
 let
   pnpm = pnpm_11;
 
-  version = "3.1.1";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "0bCdian";
     repo = "Waypaper-Engine";
     tag = "v${version}";
-    hash = "sha256-MnxxHJ6ff13N2ABqr/29uTxBbgmm1hySROVCwXEYCc0=";
+    hash = "sha256-lSdp8qILZRYzIKNpavRY/tueIIYoCET9Z3PzljEyy1o=";
   };
 
   backend = buildGoModule (finalAttrs: {
@@ -42,7 +42,7 @@ let
     buildInputs = [ wayland ];
 
     proxyVendor = true;
-    vendorHash = "sha256-yKXPQ3Q/dyn/ZHQX/lDRjkYiF+6/lUkDioqnzPlYtN0=";
+    vendorHash = "sha256-ApcqVHydoIa0c0cFzru0eakJ6jt3wXVKQ8u/9BVUMq8=";
 
     subPackages = [ "cmd/daemon" ];
 
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-8x0qzKW2iGTKIF2VI9KGEgFeSPtnOjURZHtN/azbfSw=";
+    hash = "sha256-SNhu04e7QPIHjYAvh4s/NfpqeVEGHfTpUzqFelf7gPI=";
   };
 
   patchPhase = ''
