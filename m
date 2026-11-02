From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sieve-editor-gui: 0.6.1-unstable-2025-03-12 -> 0.6.1-unstable-2026-04-21
Date: Mon, 02 Nov 2026 14:14:49 +0000
Message-ID: <582246.patch.3f227e0f9c49@nixpkgs.nixlore.dev>
In-Reply-To: <582246@nixpkgs.nixlore.dev>
References: <582246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582246/commits/3f227e0f9c4909a6ac0b3c35779b148ef7452a98
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sieve-editor-gui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
index 77b877184cde..b682173e3f82 100644
--- a/pkgs/by-name/si/sieve-editor-gui/package.nix
+++ b/pkgs/by-name/si/sieve-editor-gui/package.nix
@@ -32,7 +32,7 @@ in
 
 buildNpmPackage {
   pname = "sieve-editor-gui";
-  version = "0.6.1-unstable-2025-03-12";
+  version = "0.6.1-unstable-2026-04-21";
 
   # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
   nodejs = nodejs_22;
@@ -40,8 +40,8 @@ buildNpmPackage {
   src = fetchFromGitHub {
     owner = "thsmi";
     repo = "sieve";
-    rev = "4bcefba15314177521a45a833e53969b50f4351e";
-    hash = "sha256-jR3+YaVQ+Yd2Xm40SzQNvwWMPe0mJ6bhT96hlUz3/qU=";
+    rev = "f08b3172ca6c1f5b016426305cbbc845d2374fb0";
+    hash = "sha256-u6mR8nAOP3Ee0j9tNcmq9oBe6/3x5xYl06KoTS7Tfbo=";
   };
 
   npmDepsHash = "sha256-w2i7XsTx3hlsh/JbvShaxvDyFGcBpL66lMy7KL2tnzM=";
