From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plandex: 2.1.2 -> 2.2.1
Date: Sun, 17 May 2026 12:57:11 +0000
Message-ID: <521249.patch.b3caa43f63f2@nixpkgs.nixlore.dev>
In-Reply-To: <521249@nixpkgs.nixlore.dev>
References: <521249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521249/commits/b3caa43f63f2008d69a89b76afcdc05dde9abe6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plandex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/plandex/package.nix b/pkgs/by-name/pl/plandex/package.nix
index 693b0c2d6120..735c1ca1dfa6 100644
--- a/pkgs/by-name/pl/plandex/package.nix
+++ b/pkgs/by-name/pl/plandex/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "plandex";
-  version = "2.1.2";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "plandex-ai";
     repo = "plandex";
     rev = "cli/v${finalAttrs.version}";
-    hash = "sha256-mNNL1K+gNhYDuKpGt3FP/L4JxO/bHyebhABOpFjLLLI=";
+    hash = "sha256-JfmKuney9VLoh3XQ9TNydUmiFne+SHWhoNKB15GPVPM=";
   };
 
   ldflags = [
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/app/cli";
 
-  vendorHash = "sha256-0wYlCxg0CPPizdhJ1VfZEEcauy2rJeeTqPiiqsExBu8=";
+  vendorHash = "sha256-K6KzOxiXZY9cuCh6mTYZ/QNh+yV4y5cQk2xjL3YMLQo=";
 
   meta = {
     mainProgram = "plandex";
