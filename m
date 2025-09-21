From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2025-09-10 -> 0-unstable-2025-09-19
Date: Sun, 21 Sep 2025 10:07:15 +0000
Message-ID: <444928.patch.00643925b472@nixpkgs.nixlore.dev>
In-Reply-To: <444928@nixpkgs.nixlore.dev>
References: <444928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444928/commits/00643925b472fa9dec92f1aaa1799a41751efad2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 2a4f9b45fd1f..5c558f5eea40 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2025-09-10";
+  version = "0-unstable-2025-09-19";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "405c5ffa60a393f04ebf019281e693d5cc903c90";
-    hash = "sha256-uwUixtFLPYvB75JDeQLgJa4cphkGO5OvECoNYPuk6dQ=";
+    rev = "5bd867f1dcb1f1b1c1397c4615ce7f091c8370aa";
+    hash = "sha256-/SPWjgHiWgrLThgAxBt9gZVELH+rrJWkfhxnuKEIxd8=";
   };
 
   postPatch = ''
