From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paseo-hub: upgrade nodejs to v26
Date: Mon, 02 Nov 2026 02:45:44 +0000
Message-ID: <582064.patch.8c7f9fe9abe3@nixpkgs.nixlore.dev>
In-Reply-To: <582064@nixpkgs.nixlore.dev>
References: <582064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582064/commits/8c7f9fe9abe330d40c6e90ed45e24be4d3543240
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.1 Sol high in omp/18.14.0
---
 pkgs/by-name/pa/paseo-hub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paseo-hub/package.nix b/pkgs/by-name/pa/paseo-hub/package.nix
index 81610207ce24..c1554c5abb7d 100644
--- a/pkgs/by-name/pa/paseo-hub/package.nix
+++ b/pkgs/by-name/pa/paseo-hub/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
-  nodejs_22,
+  nodejs_26,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -25,7 +25,7 @@ buildNpmPackage (finalAttrs: {
     substituteInPlace package-lock.json --replace-fail hubflare cloudflare
   '';
 
-  nodejs = nodejs_22;
+  nodejs = nodejs_26;
   npmDepsHash = "sha256-PwY5yyviELORn6N3Benr5vi7F7UtfocFnrMGZBd9/Vw=";
 
   passthru.updateScript = nix-update-script { };
