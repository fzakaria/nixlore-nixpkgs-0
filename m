From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garm: 0.2.1 -> 0.2.2
Date: Wed, 02 Dec 2026 19:11:14 +0000
Message-ID: <596768.patch.36f5fde30590@nixpkgs.nixlore.dev>
In-Reply-To: <596768@nixpkgs.nixlore.dev>
References: <596768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596768/commits/36f5fde3059053fc599cc34f82558253a868fb56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/garm/package.nix b/pkgs/by-name/ga/garm/package.nix
index cca603b17c66..6e4049ff4be6 100644
--- a/pkgs/by-name/ga/garm/package.nix
+++ b/pkgs/by-name/ga/garm/package.nix
@@ -12,14 +12,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "garm";
-  version = "0.2.1";
+  version = "0.2.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cloudbase";
     repo = "garm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UAyS01NrvmTHWo603ICbsyxHpqWyLqPf8kppVrtwQPI=";
+    hash = "sha256-vkYwkrOTcaUSqyjzKtTaTGAqKRuiud4ddDiAmewd3UU=";
     # Add missing hashes to the lockfile, required by fetchNpmDeps.
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} $out/webapp/package-lock.json
@@ -57,7 +57,7 @@ buildGoModule (finalAttrs: {
       pname = "garm-webapp";
       inherit (finalAttrs) version;
       src = "${finalAttrs.src}/webapp";
-      npmDepsHash = "sha256-tWMkfK4k+kOv0OEyxNkxNln08fXEyQdNmpetKm55wFE=";
+      npmDepsHash = "sha256-6gB1pPiwv6X/95OxKUbQcfvsC6tqBYKSwXYHvnrL+bo=";
       installPhase = ''
         runHook preInstall
         cp -r build $out
