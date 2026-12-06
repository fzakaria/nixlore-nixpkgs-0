From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] llama-swap: 268 -> 276
Date: Sun, 06 Dec 2026 17:28:23 +0000
Message-ID: <598381.patch.c3a53baec285@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/c3a53baec2854993aa9e1b1ed59d8012b910cd4c
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v269
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v270
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v271
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v272
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v273
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v274
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v275
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v276
---
 pkgs/by-name/ll/llama-swap/package.nix | 4 ++--
 pkgs/by-name/ll/llama-swap/ui.nix      | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index e0283c6c53ad..0c0c7b577ead 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -21,7 +21,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "llama-swap";
-  version = "275";
+  version = "276";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ buildGo127Module (finalAttrs: {
     owner = "mostlygeek";
     repo = "llama-swap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DsoBENlTUdXwDweQJzgtKNS6yawSq173xwfgAsBmsJ0=";
+    hash = "sha256-DP3aYg1cQ4jZKtELBTu9fO7T3mgoRdSLoclUKO9k+XE=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
diff --git a/pkgs/by-name/ll/llama-swap/ui.nix b/pkgs/by-name/ll/llama-swap/ui.nix
index f928a05ec3ba..ae899db2388e 100644
--- a/pkgs/by-name/ll/llama-swap/ui.nix
+++ b/pkgs/by-name/ll/llama-swap/ui.nix
@@ -7,7 +7,7 @@
 buildNpmPackage (finalAttrs: {
   pname = "${llama-swap.pname}-ui";
   inherit (llama-swap) version src;
-  npmDepsHash = "sha256-vUYkqIfHE7nbpbDVMk8tCOQOP5c9rdr8dGBBBBKj0rc=";
+  npmDepsHash = "sha256-GQiBiP5UvrCJeiiHf6JA+PcKhg/SSCQIyECvIsr2/KM=";
 
   postPatch = ''
     substituteInPlace vite.config.ts \
