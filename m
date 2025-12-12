From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimblast: 0.1-unstable-2025-12-01 -> 0.1-unstable-2025-12-07
Date: Fri, 12 Dec 2025 15:27:16 +0000
Message-ID: <470171.patch.01c165d2eb32@nixpkgs.nixlore.dev>
In-Reply-To: <470171@nixpkgs.nixlore.dev>
References: <470171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470171/commits/01c165d2eb32da67bc000eb51ccc1cec86ea9425
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimblast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grimblast/package.nix b/pkgs/by-name/gr/grimblast/package.nix
index d683b2b91d76..d3cfc69831d0 100644
--- a/pkgs/by-name/gr/grimblast/package.nix
+++ b/pkgs/by-name/gr/grimblast/package.nix
@@ -19,13 +19,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grimblast";
-  version = "0.1-unstable-2025-12-01";
+  version = "0.1-unstable-2025-12-07";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "contrib";
-    rev = "e88d93f8aed2b9631b62ca273590fd3528310d7e";
-    hash = "sha256-71vBBU9GC+A+tdqAuFDRdx8WEVuj4OaVY5apoaAALkc=";
+    rev = "db18f83bebbc2cf43a21dbb26cd99aabe672d923";
+    hash = "sha256-b8YOwGDFprkQJjXsKGuSNS1pWe8w4cUW36YxlUelNpU=";
   };
 
   strictDeps = true;
