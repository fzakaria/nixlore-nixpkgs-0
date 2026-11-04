From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.echo: 0.65 -> 0.66
Date: Wed, 04 Nov 2026 08:06:59 +0000
Message-ID: <583042.patch.6607dcc39323@nixpkgs.nixlore.dev>
In-Reply-To: <583042@nixpkgs.nixlore.dev>
References: <583042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583042/commits/6607dcc3932342205f7defbb00537cafdff84e41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/echo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/echo/package.nix b/pkgs/servers/http/nginx/modules/echo/package.nix
index 03c215d76990..fc7c6a413566 100644
--- a/pkgs/servers/http/nginx/modules/echo/package.nix
+++ b/pkgs/servers/http/nginx/modules/echo/package.nix
@@ -6,14 +6,14 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "echo";
-  version = "0.65";
+  version = "0.66";
 
   src = fetchFromGitHub {
     name = "echo";
     owner = "openresty";
     repo = "echo-nginx-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DiukXNS1ZoKVMnDD/65DZxxQSS/lAKZ5b0Pp0Hs6MTc=";
+    hash = "sha256-QcOClxZ/7GczSEJo831Zk/+E4seoha+Axiiamkp3A/8=";
   };
 
   meta = {
