From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.naxsi: 1.0-unstable-2020-09-10 -> 1.3
Date: Sun, 02 Aug 2026 13:59:41 +0000
Message-ID: <548418.patch.95a91be8e7e9@nixpkgs.nixlore.dev>
In-Reply-To: <548418@nixpkgs.nixlore.dev>
References: <548418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548418/commits/95a91be8e7e9212dc707f07a12898020e10c8a02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/naxsi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules/naxsi/package.nix b/pkgs/servers/http/nginx/modules/naxsi/package.nix
index c1af28a7d076..5c5535b050ca 100644
--- a/pkgs/servers/http/nginx/modules/naxsi/package.nix
+++ b/pkgs/servers/http/nginx/modules/naxsi/package.nix
@@ -6,7 +6,7 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "naxsi";
-  version = "1.0-unstable-2020-09-10";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "nbs-system";
