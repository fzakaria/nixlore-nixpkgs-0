From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.cache-purge: 3.0.3 -> 4.0.2
Date: Thu, 22 Oct 2026 12:10:41 +0000
Message-ID: <577344.patch.051be088eed6@nixpkgs.nixlore.dev>
In-Reply-To: <577344@nixpkgs.nixlore.dev>
References: <577344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577344/commits/051be088eed63f08c36c3024755a2db154a80766
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/cache-purge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/cache-purge/package.nix b/pkgs/servers/http/nginx/modules/cache-purge/package.nix
index d1c13af70907..4371992fe97f 100644
--- a/pkgs/servers/http/nginx/modules/cache-purge/package.nix
+++ b/pkgs/servers/http/nginx/modules/cache-purge/package.nix
@@ -6,13 +6,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "cache-purge";
-  version = "3.0.3";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "nginx-modules";
     repo = "ngx_cache_purge";
     tag = finalAttrs.version;
-    hash = "sha256-i7TJGC4E6AX3+BYCK/NfYEx976h7Txu03+QgbOUWNKk=";
+    hash = "sha256-StZWsatlHcDyIG+9rfgvsPk3V/7gRqxHGrHpO8MJWYk=";
   };
 
   meta = {
