From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.develkit: 0.3.3 -> 0.3.4
Date: Sun, 02 Aug 2026 14:02:10 +0000
Message-ID: <548424.patch.b0067f4d586d@nixpkgs.nixlore.dev>
In-Reply-To: <548424@nixpkgs.nixlore.dev>
References: <548424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548424/commits/b0067f4d586d08ac7f8b07eb2f8354dd113b502c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/develkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/develkit/package.nix b/pkgs/servers/http/nginx/modules/develkit/package.nix
index cb2fceae3cdf..827d6eb791c3 100644
--- a/pkgs/servers/http/nginx/modules/develkit/package.nix
+++ b/pkgs/servers/http/nginx/modules/develkit/package.nix
@@ -6,13 +6,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "develkit";
-  version = "0.3.3";
+  version = "0.3.4";
 
   src = fetchFromGitHub {
     owner = "vision5";
     repo = "ngx_devel_kit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/RQUVHwIdNqm3UemQ/oNs2ksg8beziA4Pxejd5Yg0Pg=";
+    hash = "sha256-SXQ5KC8X9nKLbntXjEziCqJVeiX+lnBKruAVVVcexaM=";
   };
 
   meta = {
