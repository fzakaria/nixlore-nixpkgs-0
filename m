From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.subsFilter: 0.6.4-unstable-2022-01-24 -> 0.6.4
Date: Mon, 03 Aug 2026 02:08:49 +0000
Message-ID: <548643.patch.833d7f9ac26f@nixpkgs.nixlore.dev>
In-Reply-To: <548643@nixpkgs.nixlore.dev>
References: <548643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548643/commits/833d7f9ac26fa0196c665aede9f7d7a2dcc0498f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/subsFilter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules/subsFilter/package.nix b/pkgs/servers/http/nginx/modules/subsFilter/package.nix
index d45359fd3a88..b33ffb87dc0c 100644
--- a/pkgs/servers/http/nginx/modules/subsFilter/package.nix
+++ b/pkgs/servers/http/nginx/modules/subsFilter/package.nix
@@ -6,7 +6,7 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "subsFilter";
-  version = "0.6.4-unstable-2022-01-24";
+  version = "0.6.4";
 
   src = fetchFromGitHub {
     owner = "yaoweibin";
