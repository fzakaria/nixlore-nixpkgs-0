From: "vBlackOut" <26262208+vBlackOut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package description for proxyauth
Date: Tue, 01 Sep 2026 18:35:59 +0000
Message-ID: <558881.patch.0d22cb253fa0@nixpkgs.nixlore.dev>
In-Reply-To: <558881@nixpkgs.nixlore.dev>
References: <558881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558881/commits/0d22cb253fa081dc387065fab789502e14f2af1a
X-GitHub-Login: vBlackOut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxyauth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proxyauth/package.nix b/pkgs/by-name/pr/proxyauth/package.nix
index d1706a6b94b3..dc7c05c29e01 100644
--- a/pkgs/by-name/pr/proxyauth/package.nix
+++ b/pkgs/by-name/pr/proxyauth/package.nix
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
-    description = "Proxy Authentication Token - Fast authentication gateway for backend APIs";
+    description = "Edge reverse proxy for OIDC/API authentication and dashboards";
     homepage = "https://git.proxyauth.app/ProxyAuth/ProxyAuth";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ liberodark ];
