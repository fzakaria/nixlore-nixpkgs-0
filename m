From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovide: 0.17.2 -> 0.17.3
Date: Tue, 24 Nov 2026 07:37:13 +0000
Message-ID: <592458.patch.b9deba4d9014@nixpkgs.nixlore.dev>
In-Reply-To: <592458@nixpkgs.nixlore.dev>
References: <592458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592458/commits/b9deba4d90141babea70bad4d0682c20d48258d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovide/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index 4149d34ac76e..d977617f89c9 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -30,16 +30,16 @@
 
 rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
   pname = "neovide";
-  version = "0.17.2";
+  version = "0.17.3";
 
   src = fetchFromGitHub {
     owner = "neovide";
     repo = "neovide";
     tag = finalAttrs.version;
-    hash = "sha256-y8lq7zlul47sEZMfVJ54OwM5XJmnZmLlRN/ENVbG6Oc=";
+    hash = "sha256-F2Z3NsbEaDyfIH27XsI62AgYKsySJUgcx4wtSP0RCKw=";
   };
 
-  cargoHash = "sha256-QPk6wmU3W/OOEhEFSX1T07jTK9dkkzIDoIfPXCSqlOI=";
+  cargoHash = "sha256-AplCrgM4iVZr/7rsy425weroxywgptl5nIFr6zS39vk=";
 
   env = {
     SKIA_SOURCE_DIR =
