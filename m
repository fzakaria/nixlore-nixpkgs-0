From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kata-runtime: 3.32.0 -> 4.2.0
Date: Tue, 06 Oct 2026 22:36:28 +0000
Message-ID: <571093.patch.0662ed08c3f3@nixpkgs.nixlore.dev>
In-Reply-To: <571093@nixpkgs.nixlore.dev>
References: <571093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571093/commits/0662ed08c3f3ac04415fdeb6036a8dfb89791771
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kata-runtime/kata-images.nix | 4 ++--
 pkgs/by-name/ka/kata-runtime/package.nix     | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ka/kata-runtime/kata-images.nix b/pkgs/by-name/ka/kata-runtime/kata-images.nix
index 70a02f5140ea..e87a0a300d06 100644
--- a/pkgs/by-name/ka/kata-runtime/kata-images.nix
+++ b/pkgs/by-name/ka/kata-runtime/kata-images.nix
@@ -10,11 +10,11 @@ let
   images = {
     x86_64-linux = {
       suffix = "amd64";
-      hash = "sha256-ea4/6xjuoiqFebGF+NegGa4B+3Imf/4uULfQbJxqKtc=";
+      hash = "sha256-1VubfkSGdDelVp0hhPGbi83w2ZxZnuM80p3rBHTnZns=";
     };
     aarch64-linux = {
       suffix = "arm64";
-      hash = "sha256-cPx6uHXyMZ0x56dLUKx91FjhgkJaYW0nUtLrnfHz0as=";
+      hash = "sha256-g2UEIPGyizEZKoIlg+ZeUX6mZcb+E9qYpXyY/hsGq20=";
     };
   };
 
diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 04498d216120..3f5229a86a94 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  version = "3.32.0";
+  version = "4.2.0";
 
   kata-images-all = callPackage ./kata-images.nix { inherit version; };
 
@@ -39,12 +39,12 @@ buildGoModule rec {
     owner = "kata-containers";
     repo = "kata-containers";
     rev = version;
-    hash = "sha256-dnbzjYDKeAp0wFQcO5VK71vkf7ubVK5Lh9R9jjuro28=";
+    hash = "sha256-afEm5lcXD4qC2Ezhx7wyZXD5pj4uLPoSnJrvFJL+7qU=";
   };
 
   sourceRoot = "${src.name}/src/runtime";
 
-  vendorHash = "sha256-HAWobIcqwHL7jgawpOk1ZNx6vG8NApF5Nn60eZ9Fc1c=";
+  vendorHash = "sha256-4xSlafTf/CccSWiSs3S56xIt1hzG+U+7jxIawbTyj8k=";
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
