From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nginxModules.auth-a2aclr: mark broken
Date: Sat, 25 Jul 2026 19:19:04 +0000
Message-ID: <545717.patch.7a7e67942680@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717/commits/7a7e67942680de2b8621e190160a26b0bbc2e455
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/auth-a2aclr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/nginx/modules/auth-a2aclr/package.nix b/pkgs/servers/http/nginx/modules/auth-a2aclr/package.nix
index 2d353a47c014..69ce5288d03c 100644
--- a/pkgs/servers/http/nginx/modules/auth-a2aclr/package.nix
+++ b/pkgs/servers/http/nginx/modules/auth-a2aclr/package.nix
@@ -30,6 +30,7 @@ mkNginxPlugin (finalAttrs: {
   ];
 
   meta = {
+    broken = true; # overridden arpa2common package fails to build
     description = "Integrate ARPA2 Resource ACLs into nginx";
     homepage = "https://gitlab.com/arpa2/nginx-auth-a2aclr";
     license = lib.licenses.isc;
