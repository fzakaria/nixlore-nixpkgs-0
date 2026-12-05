From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vale: 3.28.1 -> 3.29.0
Date: Sat, 05 Dec 2026 03:47:57 +0000
Message-ID: <597785.patch.e7a209ffe047@nixpkgs.nixlore.dev>
In-Reply-To: <597785@nixpkgs.nixlore.dev>
References: <597785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597785/commits/e7a209ffe0474006f2cc16808114915e74b30005
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vale/package.nix b/pkgs/by-name/va/vale/package.nix
index fea9a2e5edf7..ca6753d129cf 100644
--- a/pkgs/by-name/va/vale/package.nix
+++ b/pkgs/by-name/va/vale/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "vale";
-  version = "3.28.1";
+  version = "3.29.0";
 
   subPackages = [ "cmd/vale" ];
 
@@ -18,13 +18,13 @@ buildGoModule (finalAttrs: {
     owner = "vale-cli";
     repo = "vale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CpnGwDR60YQTwzRicQl9ZYwjR6vfbpShkPYr5bFbgSU=";
+    hash = "sha256-Osger4vjsfTM6wl0cZEzZzkJDL+o06r/5USlcne7f3A=";
   };
 
   # go mod vendor prunes go-tree-sitter/php/tree_sitter/ because it is
   # headers-only. see https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-0saUjaPuUzMBBLbo4p4McH5YFYq5vvjuuCZRT0lvvMU=";
+  vendorHash = "sha256-wFa14OcAwk6tz5U+EmOnaGdMy/wpuy7SamZJoM+4pHo=";
 
   ldflags = [
     "-s"
