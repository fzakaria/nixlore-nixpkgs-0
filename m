From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea-cli: 2.0.0 -> 2.1.0
Date: Wed, 02 Dec 2026 19:51:54 +0000
Message-ID: <596780.patch.5be834d0a6ba@nixpkgs.nixlore.dev>
In-Reply-To: <596780@nixpkgs.nixlore.dev>
References: <596780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596780/commits/5be834d0a6ba9ab44a2d8aaa2f9da4bb14ac2380
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-cli/package.nix b/pkgs/by-name/gi/gitea-cli/package.nix
index 13f0af5e7c14..968bbbb3157e 100644
--- a/pkgs/by-name/gi/gitea-cli/package.nix
+++ b/pkgs/by-name/gi/gitea-cli/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitea-cli";
-  version = "2.0.0";
+  version = "2.1.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "gitea";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-htPrx0siz8G6Gt0wkoa9ACDSs+lQVWV731uzZtU43sw=";
+    hash = "sha256-RWQ+LRgZH0atFF9FkrxBRFncHSa8lL08KpbWuvWzXKQ=";
   };
 
-  vendorHash = "sha256-FqgHOt/gLPxE+A31sIqJKwNsiXpfmi/IPP+JHFG0/HY=";
+  vendorHash = "sha256-HC/vkzbsWDA80R1L43AX+NMt6dHuzTOaCG929RWdwlo=";
 
   nativeBuildInputs = [ installShellFiles ];
 
