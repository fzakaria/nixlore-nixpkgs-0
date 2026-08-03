From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.echo: 0.63 -> 0.65
Date: Mon, 03 Aug 2026 02:15:21 +0000
Message-ID: <548644.patch.38ab5b526556@nixpkgs.nixlore.dev>
In-Reply-To: <548644@nixpkgs.nixlore.dev>
References: <548644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548644/commits/38ab5b52655600fe6560113d897e6acc5433abe5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/echo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/echo/package.nix b/pkgs/servers/http/nginx/modules/echo/package.nix
index ea4a748cc50f..03c215d76990 100644
--- a/pkgs/servers/http/nginx/modules/echo/package.nix
+++ b/pkgs/servers/http/nginx/modules/echo/package.nix
@@ -6,14 +6,14 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "echo";
-  version = "0.63";
+  version = "0.65";
 
   src = fetchFromGitHub {
     name = "echo";
     owner = "openresty";
     repo = "echo-nginx-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K7oOE0yxPYLf+3YMVbBsncpHRpGHXjs/8B5QPO3MQC4=";
+    hash = "sha256-DiukXNS1ZoKVMnDD/65DZxxQSS/lAKZ5b0Pp0Hs6MTc=";
   };
 
   meta = {
