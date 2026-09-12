From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.oidc: 0.6.0 -> 0.8.0
Date: Sat, 12 Sep 2026 18:36:41 +0000
Message-ID: <562663.patch.19b34b398ea4@nixpkgs.nixlore.dev>
In-Reply-To: <562663@nixpkgs.nixlore.dev>
References: <562663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562663/commits/19b34b398ea4723e2618c27bd4ea83dc7496fa79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/oidc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/oidc/package.nix b/pkgs/servers/http/nginx/modules/oidc/package.nix
index 69f62bcefc81..6b90d7288bfb 100644
--- a/pkgs/servers/http/nginx/modules/oidc/package.nix
+++ b/pkgs/servers/http/nginx/modules/oidc/package.nix
@@ -7,14 +7,14 @@
 }:
 mkNginxPlugin (finalAttrs: {
   pname = "oidc";
-  version = "0.6.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "kjdev";
     repo = "nginx-oidc";
     rev = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-/zvE28uVYOKNx7htlg5meiQegvFupbSkhhA6l+5KDHs=";
+    hash = "sha256-d1be3U7ybfYDCoLYdIDp9JEs29+NMFTr16SRj5vOX0w=";
   };
 
   buildInputs = [
