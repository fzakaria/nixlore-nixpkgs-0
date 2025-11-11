From: =?utf-8?q?Andr=C3=A9_Schr=C3=B6der?= <andre.schroeder@andresco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.lua: 0.10.28 -> 0.10.29
Date: Tue, 11 Nov 2025 02:03:53 +0000
Message-ID: <460544.patch.4fbbf035e6ca@nixpkgs.nixlore.dev>
In-Reply-To: <460544@nixpkgs.nixlore.dev>
References: <460544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460544/commits/4fbbf035e6cab6bef6055337e7f0e04e55c03daf
X-GitHub-Login: schra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index b7b8c50e7a21..c414553c676c 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -384,14 +384,14 @@ let
 
     lua = rec {
       name = "lua";
-      version = "0.10.28";
+      version = "0.10.29";
 
       src = fetchFromGitHub {
         name = "lua";
         owner = "openresty";
         repo = "lua-nginx-module";
         rev = "v${version}";
-        hash = "sha256-GT1PpJWpEu5EciK4n9ZDz1gIU/ZdC/SAsIdu0niQy8o=";
+        hash = "sha256-z62Vwrthl1FJiTdrdhifZZe6crdi8c6sTkUim6KmVlU=";
       };
 
       inputs = [ luajit_openresty ];
