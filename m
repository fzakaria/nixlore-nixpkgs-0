From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 1.17.0 -> 1.17.1
Date: Mon, 02 Nov 2026 21:52:11 +0000
Message-ID: <582428.patch.0352a495b8b9@nixpkgs.nixlore.dev>
In-Reply-To: <582428@nixpkgs.nixlore.dev>
References: <582428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582428/commits/0352a495b8b981b1e2389ffb2861b829505b6159
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index 92f5e95af80d..00d4d93b6e93 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -14,17 +14,17 @@
 let
   package = buildGo127Module rec {
     pname = "terraform";
-    version = "1.17.0";
+    version = "1.17.1";
 
     src = fetchFromGitHub {
       owner = "hashicorp";
       repo = "terraform";
       rev = "v${version}";
-      hash = "sha256-1TcZrcpIU14lnS0yD0kqJEKkp9M/1+c3+3jEPWP/Xdw=";
+      hash = "sha256-/eQWz7J+u7Jt49difHhKqgC60jfLKNFZq25SMKJ16sk=";
     };
 
     proxyVendor = true; # darwin/linux hash mismatch
-    vendorHash = "sha256-0QVv6uLejijAjJJRMjvqvWXHVM2iIWOmhpf6IS79e+0=";
+    vendorHash = "sha256-FkhDbT6wFmWXARMRGkZDR042/m3fkP9T4ZRzQy5oWRE=";
 
     patches = [
       ./provider-path-0_15.patch
