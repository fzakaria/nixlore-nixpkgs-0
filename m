From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-css-languageserver: 1.136.1 -> 1.139.0
Date: Thu, 24 Sep 2026 14:17:03 +0000
Message-ID: <566524.patch.077c7026c9d9@nixpkgs.nixlore.dev>
In-Reply-To: <566524@nixpkgs.nixlore.dev>
References: <566524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566524/commits/077c7026c9d9bfcd92da69cdb91c1b9262a1c4ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-css-languageserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-css-languageserver/package.nix b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
index 9f8bd3f97f4a..e5c38a0c39da 100644
--- a/pkgs/by-name/vs/vscode-css-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
@@ -9,18 +9,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "vscode-css-languageserver";
-  version = "1.136.1";
+  version = "1.139.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-Y6FRttdpn353w/ykJbaE+NjM1NfXQewl9Fgux7m10lk=";
+    hash = "sha256-GTZ+JlNezWVgesT8PIAnC/HPQ/zAoF3fk37Ao6LF1F8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/extensions/css-language-features/server";
 
-  npmDepsHash = "sha256-12WHnmL68AmlZTIvghnBSsKn4zRLJaTtufkwdSbLRQE=";
+  npmDepsHash = "sha256-84JmUHlm6N+PThma7yKv8tymuwd57lYhK+RUxMeVDX4=";
 
   __structuredAttrs = true;
 
