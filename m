From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-cli: 2026.11.0 -> 2026.11.1
Date: Tue, 24 Nov 2026 22:55:44 +0000
Message-ID: <592726.patch.148274c66c99@nixpkgs.nixlore.dev>
In-Reply-To: <592726@nixpkgs.nixlore.dev>
References: <592726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592726/commits/148274c66c991a22a93b77279317ae4a1ccb57e2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bitwarden/clients/compare/cli-v2026.11.0...cli-v2026.11.1

Changelog: https://github.com/bitwarden/clients/releases/tag/cli-v2026.11.1
---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index 3add7e20ee06..890fdbf8532e 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -13,13 +13,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "bitwarden-cli";
-  version = "2026.11.0";
+  version = "2026.11.1";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     tag = "cli-v${finalAttrs.version}";
-    hash = "sha256-l/YdVJveeQC0dNCCzeM5ns19QKyOcSohUgA2RNP/VMU=";
+    hash = "sha256-i9XycoeIhmko7/gxzMkwkWBBDU1ySHg45wWE+xfz6xo=";
   };
 
   postPatch = ''
@@ -29,7 +29,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsFetcherVersion = 2;
 
-  npmDepsHash = "sha256-I+8QA5r2cDhmGg8YxNmVurhyVU8vCwU4qXTDg4VelRQ=";
+  npmDepsHash = "sha256-6YtYj+xXo29dTo7Grsf+fZ0ozomby37gMPCOPvzDh14=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     perl
