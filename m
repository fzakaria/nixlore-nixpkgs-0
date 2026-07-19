From: "k" <kashinathks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tokentopper: 0.6.0 -> 0.6.1
Date: Sun, 19 Jul 2026 06:41:07 +0000
Message-ID: <543426.patch.b9ba708883df@nixpkgs.nixlore.dev>
In-Reply-To: <543426@nixpkgs.nixlore.dev>
References: <543426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543426/commits/b9ba708883df45e1ae021f403e283bf6aedfac19
X-GitHub-Login: Juskashi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/to/tokentopper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tokentopper/package.nix b/pkgs/by-name/to/tokentopper/package.nix
index f202b2a67e1e..c0c1b11e0ddc 100644
--- a/pkgs/by-name/to/tokentopper/package.nix
+++ b/pkgs/by-name/to/tokentopper/package.nix
@@ -11,17 +11,17 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "tokentopper";
-  version = "0.6.0";
+  version = "0.6.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Kalmantic";
     repo = "tokentopper";
     tag = "tokentopper-v${finalAttrs.version}";
-    hash = "sha256-vQu6zjT72CNmTJEn4iz4cChz3PS7xgdyNkc7gXPN6zk=";
+    hash = "sha256-ZN6/a2+O6H0TkLA7E5mzCkqnsLn+FuzcH0Gy/2Zsqjo=";
   };
 
-  npmDepsHash = "sha256-fRpS3/PkuWEhm4X9aIMbyRmTD+yeGuC0+kkdsAe0ew0=";
+  npmDepsHash = "sha256-R+fUPgMlrDHifjXAwIyCe6zHC3MjDxMR4vjgqGZh+RE=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [
