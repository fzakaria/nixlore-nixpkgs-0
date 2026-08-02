From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nginxModules.push-stream: mark as broken
Date: Sun, 02 Aug 2026 10:13:50 +0000
Message-ID: <548381.patch.436ee95f2c7f@nixpkgs.nixlore.dev>
In-Reply-To: <548381@nixpkgs.nixlore.dev>
References: <548381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548381/commits/436ee95f2c7f845e917ee91daa6b0ed3d7b41593
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/push-stream/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/nginx/modules/push-stream/package.nix b/pkgs/servers/http/nginx/modules/push-stream/package.nix
index 8d9df1b59130..49ec6a5c661f 100644
--- a/pkgs/servers/http/nginx/modules/push-stream/package.nix
+++ b/pkgs/servers/http/nginx/modules/push-stream/package.nix
@@ -20,5 +20,6 @@ mkNginxPlugin (finalAttrs: {
     homepage = "https://github.com/wandenberg/nginx-push-stream-module";
     license = lib.licenses.gpl3;
     maintainers = [ ];
+    broken = true;
   };
 })
