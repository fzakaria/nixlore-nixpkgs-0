From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] k9s: 0.51.0 -> 0.60.0
Date: Sun, 06 Dec 2026 18:32:26 +0000
Message-ID: <598410.patch.a26711f7c823@nixpkgs.nixlore.dev>
In-Reply-To: <598410@nixpkgs.nixlore.dev>
References: <598410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598410/commits/a26711f7c8235dadb9904772189bbab29cd139bf
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/derailed/k9s/compare/v0.51.0...v0.60.0

Changelog: https://github.com/derailed/k9s/releases/tag/v0.60.0
---
 pkgs/by-name/k9/k9s/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index 1fb2a8b6b23c..54c9432587fb 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "k9s";
-  version = "0.51.0";
+  version = "0.60.0";
 
   src = fetchFromGitHub {
     owner = "derailed";
     repo = "k9s";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-70Rfu1BVd/QnwWXRRpwIeZ2UJNWIGixpdiOHo4v7adA=";
+    hash = "sha256-Hm6a73cYKjetLe9dfUJObFyzmtdjUrMJ671q0GFsiig=";
   };
 
   ldflags = [
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
-  vendorHash = "sha256-PkYDJK2oGl+siCG9p4R8shC0e5BhGFdJsc+ksL9J5zw=";
+  vendorHash = "sha256-TJmkQS/WHL2aNwhhMspsexLFj0h+ByIXd3Q12/xC4Ac=";
 
   # TODO investigate why some config tests are failing
   doCheck = !stdenv.hostPlatform.isDarwin;
