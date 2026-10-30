From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kata-runtime: 3.32.0 -> 4.4.0
Date: Fri, 30 Oct 2026 08:40:56 +0000
Message-ID: <580868.patch.ea43fe0ae84d@nixpkgs.nixlore.dev>
In-Reply-To: <580868@nixpkgs.nixlore.dev>
References: <580868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580868/commits/ea43fe0ae84d3be2e377177ff04c224b64784dc4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kata-runtime/kata-images.nix | 4 ++--
 pkgs/by-name/ka/kata-runtime/package.nix     | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ka/kata-runtime/kata-images.nix b/pkgs/by-name/ka/kata-runtime/kata-images.nix
index 70a02f5140ea..61e22b47df12 100644
--- a/pkgs/by-name/ka/kata-runtime/kata-images.nix
+++ b/pkgs/by-name/ka/kata-runtime/kata-images.nix
@@ -10,11 +10,11 @@ let
   images = {
     x86_64-linux = {
       suffix = "amd64";
-      hash = "sha256-ea4/6xjuoiqFebGF+NegGa4B+3Imf/4uULfQbJxqKtc=";
+      hash = "sha256-KQXril6wYOLQGxAimMfnLyGLbe1R2zFYKnsmt4gFA3A=";
     };
     aarch64-linux = {
       suffix = "arm64";
-      hash = "sha256-cPx6uHXyMZ0x56dLUKx91FjhgkJaYW0nUtLrnfHz0as=";
+      hash = "sha256-8WFKJzEqDNnLC+GzU2/aqjM4wgjjEAo5Py0jyU3gmaA=";
     };
   };
 
diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 04498d216120..3a9eec5a65d1 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  version = "3.32.0";
+  version = "4.4.0";
 
   kata-images-all = callPackage ./kata-images.nix { inherit version; };
 
@@ -39,12 +39,12 @@ buildGoModule rec {
     owner = "kata-containers";
     repo = "kata-containers";
     rev = version;
-    hash = "sha256-dnbzjYDKeAp0wFQcO5VK71vkf7ubVK5Lh9R9jjuro28=";
+    hash = "sha256-62rh9yMp/VPKYpU/oEAtcWnF2Y5/c0U2GKdDah2PIHs=";
   };
 
   sourceRoot = "${src.name}/src/runtime";
 
-  vendorHash = "sha256-HAWobIcqwHL7jgawpOk1ZNx6vG8NApF5Nn60eZ9Fc1c=";
+  vendorHash = "sha256-y9PD7GOGg1vv4JNcGots+y6zNonyyHMJ+bK7WNFrUXA=";
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
