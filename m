From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.lua: 0.10.29 -> 0.10.31
Date: Mon, 03 Aug 2026 02:04:50 +0000
Message-ID: <548641.patch.989cd758ce77@nixpkgs.nixlore.dev>
In-Reply-To: <548641@nixpkgs.nixlore.dev>
References: <548641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548641/commits/989cd758ce77b7c1016cc86bc87f363c91ce3474
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/lua/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/lua/package.nix b/pkgs/servers/http/nginx/modules/lua/package.nix
index 58c3094376ad..f8f45586e4ab 100644
--- a/pkgs/servers/http/nginx/modules/lua/package.nix
+++ b/pkgs/servers/http/nginx/modules/lua/package.nix
@@ -7,13 +7,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "lua";
-  version = "0.10.29";
+  version = "0.10.31";
 
   src = fetchFromGitHub {
     owner = "openresty";
     repo = "lua-nginx-module";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-z62Vwrthl1FJiTdrdhifZZe6crdi8c6sTkUim6KmVlU=";
+    hash = "sha256-pS3Ce8duBtD1qb/E3NNnkuNU/39D4S9dJlGIfd9hkkc=";
   };
 
   buildInputs = [ luajit_openresty ];
