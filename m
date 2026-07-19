From: "k" <kashinathks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tokentopper: 0.5.1 -> 0.6.0
Date: Sun, 19 Jul 2026 06:41:06 +0000
Message-ID: <543426.patch.77e44e9d2b78@nixpkgs.nixlore.dev>
In-Reply-To: <543426@nixpkgs.nixlore.dev>
References: <543426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543426/commits/77e44e9d2b78c3d7fdb58530055d7ad1afa65930
X-GitHub-Login: Juskashi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/to/tokentopper/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/tokentopper/package.nix b/pkgs/by-name/to/tokentopper/package.nix
index 15ed5c9b8c94..f202b2a67e1e 100644
--- a/pkgs/by-name/to/tokentopper/package.nix
+++ b/pkgs/by-name/to/tokentopper/package.nix
@@ -11,17 +11,17 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "tokentopper";
-  version = "0.5.1";
+  version = "0.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Kalmantic";
     repo = "tokentopper";
     tag = "tokentopper-v${finalAttrs.version}";
-    hash = "sha256-e6qlGlQ6Nmlxp7ZZFsz2VoVmPOfsKuuFnX8eBS9RpQ8=";
+    hash = "sha256-vQu6zjT72CNmTJEn4iz4cChz3PS7xgdyNkc7gXPN6zk=";
   };
 
-  npmDepsHash = "sha256-iv3S/g0Fwwl2d9tlYAcmqI7SUVIBIrJtUaecb+uEdeI=";
+  npmDepsHash = "sha256-fRpS3/PkuWEhm4X9aIMbyRmTD+yeGuC0+kkdsAe0ew0=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [
@@ -59,7 +59,7 @@ buildNpmPackage (finalAttrs: {
   };
 
   meta = {
-    description = "Professional AI Usage Index for Claude Code, Codex, and OpenCode";
+    description = "Professional AI Usage Index for Claude Code, Codex, OpenCode, and Gemini CLI";
     homepage = "https://openfactoryai.com/tools/tokentopper/";
     changelog = "https://github.com/Kalmantic/tokentopper/releases/tag/tokentopper-v${finalAttrs.version}";
     license = lib.licenses.mit;
