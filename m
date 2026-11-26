From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterjs-server: 1.5.5 -> 1.6.1
Date: Thu, 26 Nov 2026 00:03:50 +0000
Message-ID: <593353.patch.e454c073b162@nixpkgs.nixlore.dev>
In-Reply-To: <593353@nixpkgs.nixlore.dev>
References: <593353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593353/commits/e454c073b162f863602c40b62063a6ff04198223
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matterjs-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matterjs-server/package.nix b/pkgs/by-name/ma/matterjs-server/package.nix
index 427806a21ced..62c37e1f1c8a 100644
--- a/pkgs/by-name/ma/matterjs-server/package.nix
+++ b/pkgs/by-name/ma/matterjs-server/package.nix
@@ -12,7 +12,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "matterjs-server";
-  version = "1.5.5";
+  version = "1.6.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -20,10 +20,10 @@ buildNpmPackage (finalAttrs: {
     owner = "matter-js";
     repo = "matterjs-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A5TjsRVtIXzaFOYzy1kR0Rbdh41HqXmayM17Dg1c8eA=";
+    hash = "sha256-PUXWxsPzHoJryixXTUIHvKLjqZGc4lvRGyZl8c/TT5I=";
   };
 
-  npmDepsHash = "sha256-zlVdqIiz0uo+n0iIBsH82nrRmH9nd51fwwUp5vn9bDA=";
+  npmDepsHash = "sha256-6y1aus/TvaRovuvRgJVBRDhvfwdWaPrBttp5TYT3joI=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
