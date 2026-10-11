From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vega-lite: 6.4.3 -> 6.5.0
Date: Sun, 11 Oct 2026 12:26:20 +0000
Message-ID: <572792.patch.04416e52d9d9@nixpkgs.nixlore.dev>
In-Reply-To: <572792@nixpkgs.nixlore.dev>
References: <572792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572792/commits/04416e52d9d9a79fe1a0faec68087404ca440f1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vega-lite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vega-lite/package.nix b/pkgs/by-name/ve/vega-lite/package.nix
index f507b1cec9e0..862b5e0b10ad 100644
--- a/pkgs/by-name/ve/vega-lite/package.nix
+++ b/pkgs/by-name/ve/vega-lite/package.nix
@@ -11,16 +11,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "vega-lite";
-  version = "6.4.3";
+  version = "6.5.0";
 
   src = fetchFromGitHub {
     owner = "vega";
     repo = "vega-lite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bsPnvUleHrihsoOL98O8KTbiONx3FNuQjH9vrZ/bLTw=";
+    hash = "sha256-fEnIqKdEysuP9GLmoOXItBJevxb5ZDxARW1qbqH2L2Y=";
   };
 
-  npmDepsHash = "sha256-dni2tEYzE/AzgGldCAtBpmQK24kIRck0KQXvD2e5xfw=";
+  npmDepsHash = "sha256-3oIMOqskhMOujN7aEKX6sVP6eEFtk5VrTnb8fKi9ja8=";
 
   nativeBuildInputs = [
     pkg-config
