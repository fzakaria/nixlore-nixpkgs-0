From: "schickling-assistant" <261620128+schickling-assistant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tempo: 3.0.3 -> 3.1.0
Date: Sat, 03 Oct 2026 13:01:20 +0000
Message-ID: <569792.patch.7ad830300c20@nixpkgs.nixlore.dev>
In-Reply-To: <569792@nixpkgs.nixlore.dev>
References: <569792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569792/commits/7ad830300c203fc935b497d55680208e6952ea41
X-GitHub-Login: schickling-assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (OpenAI Codex gpt-6.1-sol)
agent-identity: unknown
agent-persona: generalist
agent-supervisor: unavailable
agent-tool: OMP
agent-tool-version: 18.4.4
agent-runtime: OMP 18.4.4
agent-model: anthropic/claude-opus-5-5
tooling-profile: dotfiles@7a9494a
---
 pkgs/by-name/te/tempo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/tempo/package.nix b/pkgs/by-name/te/tempo/package.nix
index 56e14dd80939..0ff016d64ba6 100644
--- a/pkgs/by-name/te/tempo/package.nix
+++ b/pkgs/by-name/te/tempo/package.nix
@@ -1,20 +1,20 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "tempo";
-  version = "3.0.3";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "tempo";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-DZ/tUlZyNFNk66h38kuarU4o5P1tPuVVk5pYZ+4gRSo=";
+    hash = "sha256-xDFB8go1dVMDQBRpcD7CkNolLOjv8pyY1kyZZPIWJ9w=";
   };
 
   vendorHash = null;
