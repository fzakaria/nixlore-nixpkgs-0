From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nginxModules.lua-upstream: mark as broken
Date: Sun, 02 Aug 2026 10:13:48 +0000
Message-ID: <548381.patch.bd6a0be6fdad@nixpkgs.nixlore.dev>
In-Reply-To: <548381@nixpkgs.nixlore.dev>
References: <548381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548381/commits/bd6a0be6fdad4b32682126bfbc5192e42de3fd5b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Active, but broken on our side. If somebody cares, they should step up
as maintainer.
---
 pkgs/servers/http/nginx/modules/lua-upstream/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/nginx/modules/lua-upstream/package.nix b/pkgs/servers/http/nginx/modules/lua-upstream/package.nix
index 5d2eaa351c44..02e24a2dae9d 100644
--- a/pkgs/servers/http/nginx/modules/lua-upstream/package.nix
+++ b/pkgs/servers/http/nginx/modules/lua-upstream/package.nix
@@ -26,5 +26,6 @@ mkNginxPlugin (finalAttrs: {
     homepage = "https://github.com/openresty/lua-upstream-nginx-module";
     license = lib.licenses.bsd2;
     maintainers = [ ];
+    broken = true; # Build against nginx fails
   };
 })
