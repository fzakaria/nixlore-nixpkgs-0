From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matterjs-server: 1.5.5 -> 1.6.1
Date: Sat, 28 Nov 2026 22:05:56 +0000
Message-ID: <594739.patch.72b672a0e62b@nixpkgs.nixlore.dev>
In-Reply-To: <594739@nixpkgs.nixlore.dev>
References: <594739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594739/commits/72b672a0e62b75a9adc074fd5d5dd471bcfece99
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/matter-js/matterjs-server/blob/refs/tags/v1.6.1/CHANGELOG.md
(cherry picked from commit 9860180924f3cdb463aa19d06cb92c171749f64b)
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
