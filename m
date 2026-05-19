From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-optimize-level-2: 0.3.4-unstable-2022-04-05 -> 0.4.0-unstable-2026-05-12
Date: Tue, 19 May 2026 07:00:18 +0000
Message-ID: <521836.patch.39e11ac362bf@nixpkgs.nixlore.dev>
In-Reply-To: <521836@nixpkgs.nixlore.dev>
References: <521836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521836/commits/39e11ac362bf049a6597bd178624583168824ff6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elm/packages/elm-optimize-level-2/default.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix b/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix
index 6b5e7e860ca8..f01512f97967 100644
--- a/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "elm-optimize-level-2";
-  version = "0.3.4-unstable-2022-04-05";
+  version = "0.4.0-unstable-2026-05-12";
 
   src = fetchFromGitHub {
     owner = "mdgriffith";
     repo = "elm-optimize-level-2";
-    rev = "46b0975d5349260d2492c2ee532af7230f5af407";
-    hash = "sha256-l93qrkGAmGdZdj9j97MEUiprQT7gFqtL71rb5zOJwk4=";
+    rev = "72bce44dc892dbb003c16fbc1551f5bf8e967296";
+    hash = "sha256-PAQSR/Oe/Sl54wmTG51zrFdF2pidlzf0Dy7s/c4D1vc=";
   };
 
-  npmDepsHash = "sha256-4noXdD/KUNridPlwQ2cqVcAaUoP5XUwZhpbEPHVBeqo=";
+  npmDepsHash = "sha256-Tqw5YhNdJpZcLeG8Ttsn70Bojl7EJy1lRcY57eyPLfQ=";
 
   npmFlags = [ "--ignore-scripts" ];
 
