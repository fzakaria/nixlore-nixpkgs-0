From: "Erik G" <erikgoldenstein@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet: 2.11.1 -> 2.12.0
Date: Sun, 11 Oct 2026 20:40:11 +0000
Message-ID: <572955.patch.1cb008151034@nixpkgs.nixlore.dev>
In-Reply-To: <572955@nixpkgs.nixlore.dev>
References: <572955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572955/commits/1cb008151034f39c786b7c29b8c975d7ac37d48d
X-GitHub-Login: erikgoldenstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/silverbulletmd/silverbullet/releases/tag/2.12.0

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/si/silverbullet/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
index 869105dadb39..bf10c6a589ee 100644
--- a/pkgs/by-name/si/silverbullet/package.nix
+++ b/pkgs/by-name/si/silverbullet/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "silverbullet";
-  version = "2.11.1";
+  version = "2.12.0";
 
   src = fetchFromGitHub {
     owner = "silverbulletmd";
     repo = "silverbullet";
     rev = finalAttrs.version;
-    hash = "sha256-+8q0gQ4pRdGHPE7woH/+cteLoUQ5qhEIGI+AhwkXN5E=";
+    hash = "sha256-sNNAxCxWKclCAhtQpoFixyLRf5NMliJkgHovZ469WHE=";
   };
 
-  cargoHash = "sha256-t2RDrdZsCMReDGUUu3r59OAosZNY3TMlvjo/uM2xL8g=";
+  cargoHash = "sha256-QTOVXtFlmlxjKSOV2VH8TLZ8nW1hLoGxMxjo9VNOc3k=";
 
   cargoBuildFlags = [
     "-p"
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pname = "silverbullet-frontend";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-IALStufO5TwhQbkIgSqwTYcQAL7Q+vmLDjlVYzMTyCA=";
+    npmDepsHash = "sha256-GSiHrktBqvYNAiARUjaMLLcrobMewjO9PLFX3ArxIf8=";
 
     patches = [
       (replaceVars ./override-version.patch { inherit (finalAttrs) version; })
