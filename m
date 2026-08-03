From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.moreheaders: 0.36 -> 0.40
Date: Mon, 03 Aug 2026 01:26:29 +0000
Message-ID: <548635.patch.9266ebff043c@nixpkgs.nixlore.dev>
In-Reply-To: <548635@nixpkgs.nixlore.dev>
References: <548635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548635/commits/9266ebff043c4c19a59630a118f396b495d40460
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/moreheaders/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/moreheaders/package.nix b/pkgs/servers/http/nginx/modules/moreheaders/package.nix
index 051206ac8db2..e47efb7decde 100644
--- a/pkgs/servers/http/nginx/modules/moreheaders/package.nix
+++ b/pkgs/servers/http/nginx/modules/moreheaders/package.nix
@@ -6,13 +6,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "moreheaders";
-  version = "0.36";
+  version = "0.40";
 
   src = fetchFromGitHub {
     owner = "openresty";
     repo = "headers-more-nginx-module";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-X+ygIesQ9PGm5yM+u1BOLYVpm1172P8jWwXNr3ixFY4=";
+    sha256 = "sha256-4oddjLXtJyDmxCa2ocBtNAeKWXxI38I9eHeFVw9/ANc=";
   };
 
   meta = {
