From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beszel: 0.20.0 -> 0.21.0
Date: Sun, 11 Oct 2026 00:36:17 +0000
Message-ID: <572645.patch.ae65cda1b910@nixpkgs.nixlore.dev>
In-Reply-To: <572645@nixpkgs.nixlore.dev>
References: <572645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572645/commits/ae65cda1b91053f3720e9a7413ee3bcac0bd3b16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beszel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
index cf4d5ed4066e..37e5ecfb99f3 100644
--- a/pkgs/by-name/be/beszel/package.nix
+++ b/pkgs/by-name/be/beszel/package.nix
@@ -9,13 +9,13 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "beszel";
-  version = "0.20.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "henrygd";
     repo = "beszel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F7N9IVqOk+pNrH1wIqkNthLNhqW+HmTkJB43RwBMWpo=";
+    hash = "sha256-/9vY7dY+pwPKj3cT3zXUJEu+FVFMYdT5xmlTTWjTsQ8=";
   };
 
   webui = buildNpmPackage {
@@ -52,7 +52,7 @@ buildGo127Module (finalAttrs: {
     npmDepsHash = "sha256-mYAD8FrQwa+F/VgGxFpe8vqucfZaM0PmY+gJJqw1IKk=";
   };
 
-  vendorHash = "sha256-rIDsv9BL4k04dMXm0Sqbdjt+W98SSGEaWYP/laBVFrk=";
+  vendorHash = "sha256-xQToxS84d3xF+3ebpj6+010dqrRaNkRkGLh+tJpyttA=";
 
   preBuild = ''
     mkdir -p internal/site/dist
