From: "0xrsydn" <rafayrussani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] claude-code: 2.0.17 -> 2.0.20
Date: Fri, 17 Oct 2025 17:30:13 +0000
Message-ID: <452996.patch.c85d97b4acaa@nixpkgs.nixlore.dev>
In-Reply-To: <452996@nixpkgs.nixlore.dev>
References: <452996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452996/commits/c85d97b4acaa32d5e12bc3732e47e100441f483a
X-GitHub-Login: 0xrsydn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code/package-lock.json | 4 ++--
 pkgs/by-name/cl/claude-code/package.nix       | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/package-lock.json b/pkgs/by-name/cl/claude-code/package-lock.json
index 4d7863b7ee79..1cc820a8b7c2 100644
--- a/pkgs/by-name/cl/claude-code/package-lock.json
+++ b/pkgs/by-name/cl/claude-code/package-lock.json
@@ -1,12 +1,12 @@
 {
   "name": "@anthropic-ai/claude-code",
-  "version": "2.0.15",
+  "version": "2.0.20",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "@anthropic-ai/claude-code",
-      "version": "2.0.15",
+      "version": "2.0.20",
       "license": "SEE LICENSE IN README.md",
       "bin": {
         "claude": "cli.js"
diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index d1c42a1067cd..2d6fc91e4fcf 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -14,7 +14,7 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-4JYn2ziyaWS82iTod4ityVXEj3vfBwatb6zgWAweZvM=";
   };
 
-  npmDepsHash = "sha256-g03tfNJjx/KIUu14/mqranKR4G8mo9ig74iRgCdiJuE=";
+  npmDepsHash = "sha256-VKLGwa6kXcQzq9CZT3wLhAvbgp701xD3NOwl4ZVY8I8=";
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
