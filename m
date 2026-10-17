From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin.xcode: add 27.1
Date: Sat, 17 Oct 2026 13:05:36 +0000
Message-ID: <575251.patch.d2d1d7e5e836@nixpkgs.nixlore.dev>
In-Reply-To: <575251@nixpkgs.nixlore.dev>
References: <575251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575251/commits/d2d1d7e5e83627ce877ef27780621f1208b22bbc
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/xcode/default.nix | 1 +
 pkgs/top-level/darwin-packages.nix        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
index 0984b319ddbd..08344b2ccdfb 100644
--- a/pkgs/os-specific/darwin/xcode/default.nix
+++ b/pkgs/os-specific/darwin/xcode/default.nix
@@ -136,6 +136,7 @@ lib.makeExtensible (self: {
   xcode_26_6 = requireXcode "26.6_Universal" "sha256-D2xuCXVhTLJLScQ1sxaVH8nANfgkm7/+9iYdi7/FCLI=";
   xcode_26_6_Apple_silicon = requireXcode "26.6_Apple_silicon" "sha256-UOtZRrSPNhwCLGgpNJTPrdOrVKq+7UHnUJjlxakZmOA=";
   xcode_27 = requireXcode "27" "sha256-k0YuMjPbP5Adnnx6KhQXGRi8kRLPpXJN+EUxpqYHwOE=";
+  xcode_27_1 = requireXcode "27.1" "sha256-u+/q95LSsKNpUU+CxEi6+EwO6r/dCCXHbxRUOUnIfb4=";
   xcode =
     self."xcode_${
       lib.replaceStrings [ "." ] [ "_" ] (
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index e59c0e123cb4..638748471e42 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -144,6 +144,7 @@ makeScopeWithSplicing' {
         xcode_26_6
         xcode_26_6_Apple_silicon
         xcode_27
+        xcode_27_1
         xcode
         requireXcode
         ;
