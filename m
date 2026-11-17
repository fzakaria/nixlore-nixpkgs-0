From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typos: 1.52.0 -> 1.52.2
Date: Tue, 17 Nov 2026 14:00:46 +0000
Message-ID: <589526.patch.2dd7a649100f@nixpkgs.nixlore.dev>
In-Reply-To: <589526@nixpkgs.nixlore.dev>
References: <589526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589526/commits/2dd7a649100fcb0beed7a3a0c7594606d74a2106
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typos/package.nix b/pkgs/by-name/ty/typos/package.nix
index 2b50df7890c6..ce258d8b320a 100644
--- a/pkgs/by-name/ty/typos/package.nix
+++ b/pkgs/by-name/ty/typos/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typos";
-  version = "1.52.0";
+  version = "1.52.2";
 
   src = fetchFromGitHub {
     owner = "crate-ci";
     repo = "typos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fzFXEtfkZVZTgcLeNcM2aFa22WL/KAmXUmelQdR95eY=";
+    hash = "sha256-3Esl98ZWK8bppTBpWsJ24DB4C+pjAfSLb1p+f5N9e8k=";
   };
 
-  cargoHash = "sha256-WWt1B8WNiD7Q9UiZOA+oAfj3gI6fVuAhSpZ+wbl3ne4=";
+  cargoHash = "sha256-WwKhoGaa/lsJnt48quDB/Jen8EWdFJel0L3anykOVZs=";
 
   passthru.updateScript = nix-update-script { };
 
