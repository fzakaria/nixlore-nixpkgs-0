From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.moreheaders: 0.41 -> 0.42
Date: Fri, 27 Nov 2026 19:24:33 +0000
Message-ID: <594313.patch.186be45b4d4c@nixpkgs.nixlore.dev>
In-Reply-To: <594313@nixpkgs.nixlore.dev>
References: <594313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594313/commits/186be45b4d4c2638db9bc1d8df1d097e8889f30a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/moreheaders/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/moreheaders/package.nix b/pkgs/servers/http/nginx/modules/moreheaders/package.nix
index 93fea75e19af..5a4864367635 100644
--- a/pkgs/servers/http/nginx/modules/moreheaders/package.nix
+++ b/pkgs/servers/http/nginx/modules/moreheaders/package.nix
@@ -6,13 +6,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "moreheaders";
-  version = "0.41";
+  version = "0.42";
 
   src = fetchFromGitHub {
     owner = "openresty";
     repo = "headers-more-nginx-module";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-gRcFUxebEZcO5vjoyqtIIorVK+B9r0YlooLYMoztCDk=";
+    sha256 = "sha256-N2lTHlfoXedNoYO25SZjpSSIGCPf4bUPo/3OPF7MoYg=";
   };
 
   meta = {
