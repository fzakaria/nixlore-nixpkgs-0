From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo-hub: 0.10.0 -> 0.11.0
Date: Mon, 26 Oct 2026 19:03:38 +0000
Message-ID: <579350.patch.8e7e0c1e6728@nixpkgs.nixlore.dev>
In-Reply-To: <579350@nixpkgs.nixlore.dev>
References: <579350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579350/commits/8e7e0c1e672898de6bd05c2142d9bc589ee5fb5a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getpaseo/hub/blob/refs/tags/v0.11.0/CHANGELOG.md
---
 pkgs/by-name/pa/paseo-hub/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo-hub/package.nix b/pkgs/by-name/pa/paseo-hub/package.nix
index ba91c1b9a174..81610207ce24 100644
--- a/pkgs/by-name/pa/paseo-hub/package.nix
+++ b/pkgs/by-name/pa/paseo-hub/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo-hub";
-  version = "0.10.0";
+  version = "0.11.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -17,7 +17,7 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3OToY+Ncm2mS54BN2ZMKz/gLnBgENIG6ig2SSB8a+rE=";
+    hash = "sha256-tsNlfJ62YktCzkzAcQMhEOozrNQlpEiZe7iwwqAooGo=";
   };
 
   # upstream has an invalid dep https://github.com/getpaseo/hub/pull/149
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
   '';
 
   nodejs = nodejs_22;
-  npmDepsHash = "sha256-lBePEjJFJ2we9Yx8/KK3lYw6G1S46mIFrBZRAbvWw+c=";
+  npmDepsHash = "sha256-PwY5yyviELORn6N3Benr5vi7F7UtfocFnrMGZBd9/Vw=";
 
   passthru.updateScript = nix-update-script { };
 
