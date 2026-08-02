From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.spnego-http-auth: 1.1.1-unstable-2023-04-14 -> 1.1.3
Date: Sun, 02 Aug 2026 14:02:57 +0000
Message-ID: <548425.patch.31a88715fb03@nixpkgs.nixlore.dev>
In-Reply-To: <548425@nixpkgs.nixlore.dev>
References: <548425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548425/commits/31a88715fb0385a270cfc6e9e5db7105e6fa0084
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix b/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix
index fcc8cfc0556f..efc77cb8a187 100644
--- a/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix
+++ b/pkgs/servers/http/nginx/modules/spnego-http-auth/package.nix
@@ -7,7 +7,7 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "spnego-http-auth";
-  version = "1.1.1-unstable-2023-04-14";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "stnoonan";
