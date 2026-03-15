From: "Lennart Oldenburg" <hello@lennartoldenburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] pyrra: 0.9.3 -> 0.9.4
Date: Sun, 15 Mar 2026 17:04:36 +0000
Message-ID: <500139.patch.1f8b4c4bd825@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/1f8b4c4bd82559ea0f701f037202a9f1f816b845
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyrra-dev/pyrra/releases/tag/v0.9.4
(cherry picked from commit 7ef5411786c8e05f9c79738d73b5a5e753807201)
---
 pkgs/by-name/py/pyrra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyrra/package.nix b/pkgs/by-name/py/pyrra/package.nix
index c51a47a16e3b..6cf65671d188 100644
--- a/pkgs/by-name/py/pyrra/package.nix
+++ b/pkgs/by-name/py/pyrra/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "pyrra";
-  version = "0.9.3";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "pyrra-dev";
     repo = "pyrra";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3eEnwS3nnDuIYfZCDUrWFeNmAHEGWtpxtSVoI+XIMVM=";
+    hash = "sha256-XJIYCGv9XOIMxqOjq7u536EhfSIAjLNCNeuwnXUhBMs=";
   };
 
   vendorHash = "sha256-E2/OrAC2Wkv7OYPjs9ROE1RL4UUXYTByJZRY1qZB3gE=";
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     pname = "${finalAttrs.pname}-ui";
     src = "${finalAttrs.src}/ui";
 
-    npmDepsHash = "sha256-1KSkYUIJy6uci+Cy2q4dXO2PGpnwKcXQmWaWmpjPneA=";
+    npmDepsHash = "sha256-gbVKnz1F1qfyD0/FAYn0YkIkejv3bvoxyzRsZhqw7Ws=";
 
     installPhase = ''
       runHook preInstall
