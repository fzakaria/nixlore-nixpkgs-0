From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] truehdd: 0.6.2 -> 0.6.4
Date: Wed, 25 Nov 2026 19:04:02 +0000
Message-ID: <593233.patch.c2f66ed03407@nixpkgs.nixlore.dev>
In-Reply-To: <593233@nixpkgs.nixlore.dev>
References: <593233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593233/commits/c2f66ed034078dfe77b1f63a138aca8287905ff1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/truehdd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/truehdd/package.nix b/pkgs/by-name/tr/truehdd/package.nix
index c41866c94d18..b43b42f97e17 100644
--- a/pkgs/by-name/tr/truehdd/package.nix
+++ b/pkgs/by-name/tr/truehdd/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "truehdd";
-  version = "0.6.2";
+  version = "0.6.4";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "truehdd";
     repo = "truehdd";
     tag = finalAttrs.version;
-    hash = "sha256-MpJmAEBUdPY7+VSbw0VILr2Smcnfu1WmWOB/uOyPOlM=";
+    hash = "sha256-PYQmiBt7JWDg8OxNrTPk9slpyjEL6inhYxwoSScSd1M=";
   };
 
-  cargoHash = "sha256-BWJUIJcXRjrb2P0EXNdvhVkyq93J3CkYPUYdXgEsYQ4=";
+  cargoHash = "sha256-CFuMzfMGWQ98+GDPtJAr067Dzs8/gUkgIL84hEBm6eA=";
 
   env.VERGEN_GIT_DESCRIBE = finalAttrs.version;
 
