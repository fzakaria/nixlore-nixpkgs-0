From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] truehdd: 0.6.4 -> 0.7.1
Date: Sat, 05 Dec 2026 17:50:08 +0000
Message-ID: <598044.patch.7ecf40d53a87@nixpkgs.nixlore.dev>
In-Reply-To: <598044@nixpkgs.nixlore.dev>
References: <598044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598044/commits/7ecf40d53a87864f7f84a98f6c7ce054030a259b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/truehdd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/truehdd/package.nix b/pkgs/by-name/tr/truehdd/package.nix
index b43b42f97e17..e186a61a5605 100644
--- a/pkgs/by-name/tr/truehdd/package.nix
+++ b/pkgs/by-name/tr/truehdd/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "truehdd";
-  version = "0.6.4";
+  version = "0.7.1";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "truehdd";
     repo = "truehdd";
     tag = finalAttrs.version;
-    hash = "sha256-PYQmiBt7JWDg8OxNrTPk9slpyjEL6inhYxwoSScSd1M=";
+    hash = "sha256-FTWZ2o6Cl1TPwh3t+c1r/pT/NGmMDRI3nS2DOWyIxfg=";
   };
 
-  cargoHash = "sha256-CFuMzfMGWQ98+GDPtJAr067Dzs8/gUkgIL84hEBm6eA=";
+  cargoHash = "sha256-8DRzRwswv+U2VoPPd6nlCwAHZTh+gipi8hMFHAxSr4A=";
 
   env.VERGEN_GIT_DESCRIBE = finalAttrs.version;
 
