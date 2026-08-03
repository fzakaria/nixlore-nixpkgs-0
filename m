From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.pam: 1.5.3 -> 1.5.5
Date: Mon, 03 Aug 2026 02:08:48 +0000
Message-ID: <548642.patch.9d4233a67192@nixpkgs.nixlore.dev>
In-Reply-To: <548642@nixpkgs.nixlore.dev>
References: <548642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548642/commits/9d4233a67192ed3d4b6b0520da116c09f66dad05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/pam/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/pam/package.nix b/pkgs/servers/http/nginx/modules/pam/package.nix
index bb2bb00331b8..4c9166dd40a0 100644
--- a/pkgs/servers/http/nginx/modules/pam/package.nix
+++ b/pkgs/servers/http/nginx/modules/pam/package.nix
@@ -7,13 +7,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "pam";
-  version = "1.5.3";
+  version = "1.5.5";
 
   src = fetchFromGitHub {
     owner = "sto";
     repo = "ngx_http_auth_pam_module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kojk0/zxAktpZ/8YvCglVlN0xi+jELYGMcU8CZukliY=";
+    hash = "sha256-ESlrWZwpLE0bVS1MwTc2Zcu7892HsaCQ7APGsmdbIuU=";
   };
 
   buildInputs = [ pam ];
