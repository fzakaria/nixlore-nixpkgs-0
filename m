From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darwin.xcode: add 27.2
Date: Sat, 17 Oct 2026 13:05:37 +0000
Message-ID: <575251.patch.c9fb4f748a44@nixpkgs.nixlore.dev>
In-Reply-To: <575251@nixpkgs.nixlore.dev>
References: <575251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575251/commits/c9fb4f748a4407519ed5dec885a524a3430cefcb
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/xcode/default.nix | 1 +
 pkgs/top-level/darwin-packages.nix        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
index 08344b2ccdfb..e137c058134b 100644
--- a/pkgs/os-specific/darwin/xcode/default.nix
+++ b/pkgs/os-specific/darwin/xcode/default.nix
@@ -137,6 +137,7 @@ lib.makeExtensible (self: {
   xcode_26_6_Apple_silicon = requireXcode "26.6_Apple_silicon" "sha256-UOtZRrSPNhwCLGgpNJTPrdOrVKq+7UHnUJjlxakZmOA=";
   xcode_27 = requireXcode "27" "sha256-k0YuMjPbP5Adnnx6KhQXGRi8kRLPpXJN+EUxpqYHwOE=";
   xcode_27_1 = requireXcode "27.1" "sha256-u+/q95LSsKNpUU+CxEi6+EwO6r/dCCXHbxRUOUnIfb4=";
+  xcode_27_2 = requireXcode "27.2" "sha256-zs5OMdddog5+11qHlkkDMC7liJ4qllxmF4qiVy4zdf8=";
   xcode =
     self."xcode_${
       lib.replaceStrings [ "." ] [ "_" ] (
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 638748471e42..4a129f499800 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -145,6 +145,7 @@ makeScopeWithSplicing' {
         xcode_26_6_Apple_silicon
         xcode_27
         xcode_27_1
+        xcode_27_2
         xcode
         requireXcode
         ;
