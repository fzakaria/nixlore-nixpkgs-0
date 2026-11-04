From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.moreheaders: 0.40 -> 0.41
Date: Wed, 04 Nov 2026 08:04:41 +0000
Message-ID: <583039.patch.5e244d7d2566@nixpkgs.nixlore.dev>
In-Reply-To: <583039@nixpkgs.nixlore.dev>
References: <583039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583039/commits/5e244d7d256639199f609742b14f71c0193e73c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/moreheaders/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/moreheaders/package.nix b/pkgs/servers/http/nginx/modules/moreheaders/package.nix
index e47efb7decde..93fea75e19af 100644
--- a/pkgs/servers/http/nginx/modules/moreheaders/package.nix
+++ b/pkgs/servers/http/nginx/modules/moreheaders/package.nix
@@ -6,13 +6,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "moreheaders";
-  version = "0.40";
+  version = "0.41";
 
   src = fetchFromGitHub {
     owner = "openresty";
     repo = "headers-more-nginx-module";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-4oddjLXtJyDmxCa2ocBtNAeKWXxI38I9eHeFVw9/ANc=";
+    sha256 = "sha256-gRcFUxebEZcO5vjoyqtIIorVK+B9r0YlooLYMoztCDk=";
   };
 
   meta = {
