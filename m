From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miller: 6.22.0 -> 6.23.1
Date: Mon, 23 Nov 2026 01:19:21 +0000
Message-ID: <591927.patch.f8b3e56c70b5@nixpkgs.nixlore.dev>
In-Reply-To: <591927@nixpkgs.nixlore.dev>
References: <591927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591927/commits/f8b3e56c70b5547daca629a43f42cbde8ea90080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miller/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/miller/package.nix b/pkgs/by-name/mi/miller/package.nix
index a70340a50502..a302dab5279b 100644
--- a/pkgs/by-name/mi/miller/package.nix
+++ b/pkgs/by-name/mi/miller/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "miller";
-  version = "6.22.0";
+  version = "6.23.1";
 
   src = fetchFromGitHub {
     owner = "johnkerl";
     repo = "miller";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VIdX7yO45jjaYApNCays4knwLIjRG8GNkWeNGXKIs6M=";
+    hash = "sha256-cjvWu8DzJFw+WcIt0prtqr3kIfjvAi81YUJn2txKRqQ=";
   };
 
   outputs = [
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     "man"
   ];
 
-  vendorHash = "sha256-9ioeIPtEWmC3vY3rIPdRl3+0a2cKpH7VhmLVi7ioQK8=";
+  vendorHash = "sha256-UEkaU1GT8zbHG0sxkRBgt0WP1PxI0eWhRRD+gdEJuYc=";
 
   subPackages = [ "cmd/mlr" ];
 
