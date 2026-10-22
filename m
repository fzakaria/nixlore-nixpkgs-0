From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.njs: 1.0.1 -> 1.0.2
Date: Thu, 22 Oct 2026 12:06:42 +0000
Message-ID: <577340.patch.f19129b99736@nixpkgs.nixlore.dev>
In-Reply-To: <577340@nixpkgs.nixlore.dev>
References: <577340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577340/commits/f19129b9973610e9671a2e24f5558445977b6956
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/njs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/njs/package.nix b/pkgs/servers/http/nginx/modules/njs/package.nix
index 0307eebcb8ca..16f5415ad65d 100644
--- a/pkgs/servers/http/nginx/modules/njs/package.nix
+++ b/pkgs/servers/http/nginx/modules/njs/package.nix
@@ -10,13 +10,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "njs";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "nginx";
     repo = "njs";
     tag = finalAttrs.version;
-    hash = "sha256-6KlaJAxyi0/6yGzc68kSa7X/5WrBfI2Vpi0fe+spoD0=";
+    hash = "sha256-W30H50g9i3zSpSWDWm24MpZRCy+/RAVgoHDbYJJvr0U=";
   };
 
   preConfigure = ''
