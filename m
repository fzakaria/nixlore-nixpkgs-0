From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxyt: 0.0.7 -> 0.1.2
Date: Wed, 18 Nov 2026 10:23:56 +0000
Message-ID: <589875.patch.d80d92741e7a@nixpkgs.nixlore.dev>
In-Reply-To: <589875@nixpkgs.nixlore.dev>
References: <589875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589875/commits/d80d92741e7a1586d8d8fff4706d70c45658a519
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaxxstorm/proxyt/compare/v0.0.7...v0.1.2

Changelog: https://github.com/jaxxstorm/proxyt/releases/v0.1.2
---
 pkgs/by-name/pr/proxyt/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/proxyt/package.nix b/pkgs/by-name/pr/proxyt/package.nix
index 37962bc86288..7262ad886e59 100644
--- a/pkgs/by-name/pr/proxyt/package.nix
+++ b/pkgs/by-name/pr/proxyt/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "proxyt";
-  version = "0.0.7";
+  version = "0.1.2";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "jaxxstorm";
     repo = "proxyt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6+MgmhacH0oZY9ksZdBpv/tH4su8EBtHOiBIbR3ZXxo=";
+    hash = "sha256-WxGNETvuscHzUHXM/t48dHapz7q7iVl1MO4qeflsslk=";
   };
 
-  vendorHash = "sha256-eAOU4DRnvfHdIc3cXMCAHbw7AZJWkEk/u3ae+K43CVc=";
+  vendorHash = "sha256-aB9SIedNgOHF7cNjD1iQKrZsdmuFA9SbEh9Oh1FdqtY=";
 
   ldflags = [
     "-s"
@@ -44,8 +44,10 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/proxyt completion zsh)
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
-    changelog = "https://github.com/jaxxstorm/proxyt/releases/${finalAttrs.version}";
+    changelog = "https://github.com/jaxxstorm/proxyt/releases/v${finalAttrs.version}";
     description = "Simple proxy for the Tailscale control plane";
     homepage = "https://github.com/jaxxstorm/proxyt";
     license = lib.licenses.mit;
