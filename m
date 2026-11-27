From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slint-lsp: 1.18.1 -> 1.19.1
Date: Fri, 27 Nov 2026 11:20:46 +0000
Message-ID: <594062.patch.df0d8dd70b9c@nixpkgs.nixlore.dev>
In-Reply-To: <594062@nixpkgs.nixlore.dev>
References: <594062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594062/commits/df0d8dd70b9c6710c126c5ee862ccfc9313750c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slint-lsp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slint-lsp/package.nix b/pkgs/by-name/sl/slint-lsp/package.nix
index 2c6874a50754..5d3d986328cf 100644
--- a/pkgs/by-name/sl/slint-lsp/package.nix
+++ b/pkgs/by-name/sl/slint-lsp/package.nix
@@ -19,14 +19,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "slint-lsp";
-  version = "1.18.1";
+  version = "1.19.1";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-et+y/JXBCG0RFFY8viMPGjneQAzyQKD+pBSpsKBt+DU=";
+    hash = "sha256-u9yeqXEjHndV7QcokcpNl+oYnt0BGnqDSDEtIPOTO9k=";
   };
 
-  cargoHash = "sha256-vC9flaCsV3DwnafunrXglP/TO46O8n2lZN2im6i8BQE=";
+  cargoHash = "sha256-H7CCgBcla1XRNIFhqoUSmBX//i4LwvyFuFuZ1smT3O4=";
 
   rpathLibs = [
     fontconfig
