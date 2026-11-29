From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solidcraft: 0.51.2 -> 0.52.0
Date: Sun, 29 Nov 2026 15:22:57 +0000
Message-ID: <595081.patch.a61ba8d3f9e7@nixpkgs.nixlore.dev>
In-Reply-To: <595081@nixpkgs.nixlore.dev>
References: <595081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595081/commits/a61ba8d3f9e765c2a9a3992be682c2281be519ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solidcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
index d8febfe3fdcb..2eb9d59693a6 100644
--- a/pkgs/by-name/so/solidcraft/package.nix
+++ b/pkgs/by-name/so/solidcraft/package.nix
@@ -25,17 +25,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solidcraft";
-  version = "0.51.2";
+  version = "0.52.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tangency-labs";
     repo = "solidcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nZjv/4FoUeEh8wygN6rF+8m+BMkszxNiLWd/ONqAMvk=";
+    hash = "sha256-0F5rQaR9vBoti1kYkiXRwaf4RfjxZWUl0jIn4hmxLGY=";
   };
 
-  cargoHash = "sha256-DXLv9sUBsjWQ8VJooDws1kpV71PPokPdYODee48e35g=";
+  cargoHash = "sha256-K69C0MNYJzwr5VjqHe98C7K80jN0OQ4qmC3evuE+ssc=";
 
   cargoBuildFlags = [
     "-p"
