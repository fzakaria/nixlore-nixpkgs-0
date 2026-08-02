From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.njs: 0.9.4 -> 1.0.0
Date: Sun, 02 Aug 2026 14:00:45 +0000
Message-ID: <548420.patch.f3dced00971e@nixpkgs.nixlore.dev>
In-Reply-To: <548420@nixpkgs.nixlore.dev>
References: <548420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548420/commits/f3dced00971eef97a88b53ea0a55bd69aacc07bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/njs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/njs/package.nix b/pkgs/servers/http/nginx/modules/njs/package.nix
index a6b3af2f36ff..c275ae255845 100644
--- a/pkgs/servers/http/nginx/modules/njs/package.nix
+++ b/pkgs/servers/http/nginx/modules/njs/package.nix
@@ -9,13 +9,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "njs";
-  version = "0.9.4";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "nginx";
     repo = "njs";
     tag = finalAttrs.version;
-    hash = "sha256-Ee55QKaeZ0mYGKUroKr/AYGoOCakEonU483qkhmZdzU=";
+    hash = "sha256-svZvAVcIm13SVf4O5rgZOigJ8IKuaPQrnZenkZaDluQ=";
   };
 
   preConfigure = ''
