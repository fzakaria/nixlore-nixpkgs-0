From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniz: 3.1.1 -> 3.1.2
Date: Mon, 06 Jul 2026 19:04:36 +0000
Message-ID: <539043.patch.07bdbb193d2c@nixpkgs.nixlore.dev>
In-Reply-To: <539043@nixpkgs.nixlore.dev>
References: <539043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539043/commits/07bdbb193d2ca66f57b08d41e80500445f2617a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0230547c824d178803c57bad01756a7a16a56578)
---
 pkgs/by-name/mi/miniz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miniz/package.nix b/pkgs/by-name/mi/miniz/package.nix
index 55a0d4fd983f..18608a12261a 100644
--- a/pkgs/by-name/mi/miniz/package.nix
+++ b/pkgs/by-name/mi/miniz/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miniz";
-  version = "3.1.1";
+  version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "richgel999";
     repo = "miniz";
     rev = finalAttrs.version;
-    hash = "sha256-hRB/0TVVQjr4VwjozfRnYKUJfeqO+1PNfdvP/rrOCR4=";
+    hash = "sha256-/MAJWZXZ+pbelFduGE75rK/x9qEzxSFEj8RJWe3JUv0=";
   };
   passthru.updateScript = nix-update-script { };
 
