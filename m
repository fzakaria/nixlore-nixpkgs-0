From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.vod: 1.10.0 -> 1.10.1
Date: Sun, 11 Oct 2026 17:06:00 +0000
Message-ID: <572889.patch.b60a7cb571cb@nixpkgs.nixlore.dev>
In-Reply-To: <572889@nixpkgs.nixlore.dev>
References: <572889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572889/commits/b60a7cb571cb70aaf3e1eb892ebafafe68d5a04b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/vod/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/vod/package.nix b/pkgs/servers/http/nginx/modules/vod/package.nix
index 564dba5c8ec3..04f4e660eea1 100644
--- a/pkgs/servers/http/nginx/modules/vod/package.nix
+++ b/pkgs/servers/http/nginx/modules/vod/package.nix
@@ -12,13 +12,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "vod";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "dio-az";
     repo = "nginx-vod-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1c9KyxZq45/AsAg9wRUD+RWfTgrCOJJwAceFYNXnVsU=";
+    hash = "sha256-DuQ6648BHhjTUsCEYmcgl8nWgwwRy8PNzgzQwthiDZk=";
   };
 
   postPatch = ''
