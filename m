From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] nginxModules.limit-speed: fix version date
Date: Fri, 07 Aug 2026 01:26:58 +0000
Message-ID: <550063.patch.aa971e68b10a@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/aa971e68b10ace77b52be3a6011e093d84036e57
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yaoweibin/nginx_limit_speed_module/commit/f77ad4a56fbb134878e75827b40cf801990ed936 was made at 2014-05-21
---
 pkgs/servers/http/nginx/modules/limit-speed/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules/limit-speed/package.nix b/pkgs/servers/http/nginx/modules/limit-speed/package.nix
index 41ccaaa2a14c..6f3254e9173d 100644
--- a/pkgs/servers/http/nginx/modules/limit-speed/package.nix
+++ b/pkgs/servers/http/nginx/modules/limit-speed/package.nix
@@ -6,7 +6,7 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "limit-speed";
-  version = "0.1-unstable-2014-03-21";
+  version = "0.1-unstable-2014-05-21";
 
   src = fetchFromGitHub {
     owner = "yaoweibin";
