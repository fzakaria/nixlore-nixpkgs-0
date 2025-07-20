From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cup-docker: hardcode finalAttrs.pname
Date: Sun, 20 Jul 2025 15:47:02 +0000
Message-ID: <426967.patch.4d49149230ec@nixpkgs.nixlore.dev>
In-Reply-To: <426967@nixpkgs.nixlore.dev>
References: <426967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426967/commits/4d49149230ec383e425a4e79d488f6d9715fe617
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cup-docker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
index 3722fe42553c..03695438dbe4 100644
--- a/pkgs/by-name/cu/cup-docker/package.nix
+++ b/pkgs/by-name/cu/cup-docker/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   web = stdenvNoCC.mkDerivation (finalAttrsWeb: {
-    pname = "${finalAttrs.pname}-web";
+    pname = "cup-docker-web";
     inherit (finalAttrs) version src;
     impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
       "GIT_PROXY_COMMAND"
