From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.njs: 1.0.0 -> 1.0.1
Date: Wed, 09 Sep 2026 12:40:57 +0000
Message-ID: <561594.patch.12c254028484@nixpkgs.nixlore.dev>
In-Reply-To: <561594@nixpkgs.nixlore.dev>
References: <561594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561594/commits/12c25402848464a684b020ff7894816fec8e0ee7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/njs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/njs/package.nix b/pkgs/servers/http/nginx/modules/njs/package.nix
index c275ae255845..4d7cd7c13e91 100644
--- a/pkgs/servers/http/nginx/modules/njs/package.nix
+++ b/pkgs/servers/http/nginx/modules/njs/package.nix
@@ -9,13 +9,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "njs";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "nginx";
     repo = "njs";
     tag = finalAttrs.version;
-    hash = "sha256-svZvAVcIm13SVf4O5rgZOigJ8IKuaPQrnZenkZaDluQ=";
+    hash = "sha256-6KlaJAxyi0/6yGzc68kSa7X/5WrBfI2Vpi0fe+spoD0=";
   };
 
   preConfigure = ''
