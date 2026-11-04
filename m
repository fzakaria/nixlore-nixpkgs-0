From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.vod: 1.10.1 -> 1.11.2
Date: Wed, 04 Nov 2026 08:23:47 +0000
Message-ID: <583091.patch.1bb3e81ccb77@nixpkgs.nixlore.dev>
In-Reply-To: <583091@nixpkgs.nixlore.dev>
References: <583091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583091/commits/1bb3e81ccb779864d19b86a18f2e92b63b0d7970
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/vod/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/vod/package.nix b/pkgs/servers/http/nginx/modules/vod/package.nix
index 04f4e660eea1..465e3b9c0be4 100644
--- a/pkgs/servers/http/nginx/modules/vod/package.nix
+++ b/pkgs/servers/http/nginx/modules/vod/package.nix
@@ -12,13 +12,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "vod";
-  version = "1.10.1";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "dio-az";
     repo = "nginx-vod-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DuQ6648BHhjTUsCEYmcgl8nWgwwRy8PNzgzQwthiDZk=";
+    hash = "sha256-ysgNA3pp4+ycFmHQoHvPF8UvXBqQmI80+w/VHEM5W/Y=";
   };
 
   postPatch = ''
