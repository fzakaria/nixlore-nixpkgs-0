From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: sdk-v0.0.5-unstable-2026-07-17 -> sdk-v0.0.5-unstable-2026-07-26
Date: Sun, 26 Jul 2026 05:23:04 +0000
Message-ID: <545844.patch.c5a3e112d6ae@nixpkgs.nixlore.dev>
In-Reply-To: <545844@nixpkgs.nixlore.dev>
References: <545844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545844/commits/c5a3e112d6ae0be5f7b201c9c99a41cf0e76980a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 87326f81842d..cb8c7160213b 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -8,12 +8,12 @@
 }:
 let
   pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-07-17";
+  version = "sdk-v0.0.5-unstable-2026-07-26";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "d15aa5a09dc0226f0a292699e35f14243e61d65e";
-    hash = "sha256-S1WzSYs9of11Onw/hK+stSmakjJJhq1rs6mcW8m+xlc=";
+    rev = "c40d2ae92595fd40962923b100b93405e597b6b1";
+    hash = "sha256-ci4Flm9HETLm8Zgmwprtl8fAnUssgbGadjB6fEW6eo4=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
