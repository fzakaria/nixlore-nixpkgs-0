From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.shibboleth: 2.0.1-unstable-2020-09-04 -> 20150121
Date: Sun, 02 Aug 2026 14:16:51 +0000
Message-ID: <548431.patch.6ed460eae011@nixpkgs.nixlore.dev>
In-Reply-To: <548431@nixpkgs.nixlore.dev>
References: <548431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548431/commits/6ed460eae011fc498f1a96b2ddd904771716e171
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/shibboleth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules/shibboleth/package.nix b/pkgs/servers/http/nginx/modules/shibboleth/package.nix
index 061783d0fb99..5778c5418024 100644
--- a/pkgs/servers/http/nginx/modules/shibboleth/package.nix
+++ b/pkgs/servers/http/nginx/modules/shibboleth/package.nix
@@ -6,7 +6,7 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "shibboleth";
-  version = "2.0.1-unstable-2020-09-04";
+  version = "20150121";
 
   src = fetchFromGitHub {
     owner = "nginx-shib";
