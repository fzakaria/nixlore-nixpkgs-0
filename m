From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.fancyindex: 0.5.2 -> 0.6.0
Date: Sun, 02 Aug 2026 14:15:53 +0000
Message-ID: <548430.patch.b5a373cb2f83@nixpkgs.nixlore.dev>
In-Reply-To: <548430@nixpkgs.nixlore.dev>
References: <548430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548430/commits/b5a373cb2f831dd88f29e63359245da097082fac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/fancyindex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/fancyindex/package.nix b/pkgs/servers/http/nginx/modules/fancyindex/package.nix
index e91359568288..b8be79fe85b9 100644
--- a/pkgs/servers/http/nginx/modules/fancyindex/package.nix
+++ b/pkgs/servers/http/nginx/modules/fancyindex/package.nix
@@ -6,13 +6,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "fancyindex";
-  version = "0.5.2";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "aperezdc";
     repo = "ngx-fancyindex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-70bEZ5EVM3jjY5b9azXYBvJnFDoqgGXu0F7JcWkhWVk=";
+    hash = "sha256-97HCAm3hcgrwyOvBEwC+vcVkuuzedgHC67+w8OK2bEQ=";
   };
 
   meta = {
