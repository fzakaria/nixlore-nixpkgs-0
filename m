From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-11-20 -> 0-unstable-2025-11-21
Date: Fri, 21 Nov 2025 05:27:22 +0000
Message-ID: <463641.patch.4f66382f5e98@nixpkgs.nixlore.dev>
In-Reply-To: <463641@nixpkgs.nixlore.dev>
References: <463641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463641/commits/4f66382f5e989c5d7b29b61642d0f84326c31e17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 0c76fb13dbc4..b64e88fa29b1 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -8,12 +8,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2025-11-20";
+  version = "0-unstable-2025-11-21";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "5389818cb714afeeca30ceef3c012498bba7f709";
-    hash = "sha256-ld/bWHJPGoDO7lyXnmGCzSt1f3A/JA8azJcj0C5HT8E=";
+    rev = "9fbba7ab27b5567c60d908320aed45b6b838583a";
+    hash = "sha256-vO5zx8HRTbVGXyMFlA1jJ7JsrOocu9uesZ7q+or4gbE=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
