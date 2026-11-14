From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 1.17.1 -> 1.17.2
Date: Sat, 14 Nov 2026 11:26:06 +0000
Message-ID: <588089.patch.8de12233f0fe@nixpkgs.nixlore.dev>
In-Reply-To: <588089@nixpkgs.nixlore.dev>
References: <588089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588089/commits/8de12233f0feb863764ab1c8aff717be88569432
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index aaff6600d7d6..f2f2006eea5c 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -16,17 +16,17 @@
 let
   package = buildGoModule rec {
     pname = "terraform";
-    version = "1.17.1";
+    version = "1.17.2";
 
     src = fetchFromGitHub {
       owner = "hashicorp";
       repo = "terraform";
       tag = "v${version}";
-      hash = "sha256-/eQWz7J+u7Jt49difHhKqgC60jfLKNFZq25SMKJ16sk=";
+      hash = "sha256-3BAhqhFJISNV4d6tFDim2lx2um/wpfOhCd8+nVtyOsk=";
     };
 
     proxyVendor = true; # darwin/linux hash mismatch
-    vendorHash = "sha256-FkhDbT6wFmWXARMRGkZDR042/m3fkP9T4ZRzQy5oWRE=";
+    vendorHash = "sha256-u+Ydn08/+9xLXVOiUFI5C/XlCk9LUsO668nlR5jVXtQ=";
 
     patches = [
       ./provider-path-0_15.patch
