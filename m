From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lauti.frontend: 1.0.0 -> 1.1.0
Date: Sat, 30 Aug 2025 18:32:12 +0000
Message-ID: <438696.patch.ff28262a5eff@nixpkgs.nixlore.dev>
In-Reply-To: <438696@nixpkgs.nixlore.dev>
References: <438696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438696/commits/ff28262a5effc080ebdf756476680b1137a10406
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lauti/frontend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lauti/frontend.nix b/pkgs/by-name/la/lauti/frontend.nix
index 1e0cf2851692..96ce091dc19d 100644
--- a/pkgs/by-name/la/lauti/frontend.nix
+++ b/pkgs/by-name/la/lauti/frontend.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-uIDBE4ewdzrtJqOjFQTAei1TpAjQMRqls7CtG1h8KnA=";
+    hash = "sha256-8+bAqWg6sqWQcjEdhS/tDZ1farY6VQ++lvbAfpwOeRE=";
   };
 
   nativeBuildInputs = [
