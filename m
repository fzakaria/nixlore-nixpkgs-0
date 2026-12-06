From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: 11.1.1 -> 12.0.0
Date: Sun, 06 Dec 2026 00:48:26 +0000
Message-ID: <598147.patch.550a49a2e796@nixpkgs.nixlore.dev>
In-Reply-To: <598147@nixpkgs.nixlore.dev>
References: <598147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598147/commits/550a49a2e79608127cc5c8dd0e4cf14d2c3e4bb5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PrismLauncher/PrismLauncher/compare/11.1.1...12.0.0

Changelog: https://github.com/PrismLauncher/PrismLauncher/releases/tag/12.0.0
(cherry picked from commit 657d5509bdd678705dd2233ce6dd1540b72f6c94)
---
 pkgs/by-name/pr/prismlauncher-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index 4cf2a6596708..a077f7f7892b 100644
--- a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
@@ -27,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prismlauncher-unwrapped";
-  version = "11.1.1";
+  version = "12.0.0";
 
   src = fetchFromGitHub {
     owner = "PrismLauncher";
     repo = "PrismLauncher";
     tag = finalAttrs.version;
-    hash = "sha256-vSCiCDatoRnA1vpqLDuelC/2cBCKp+fXGT/O0DYjHuk=";
+    hash = "sha256-+a6KG47bjzExzImkAVWj6wLnERwaMyAraEkp4YxfpOo=";
   };
 
   postUnpack = ''
