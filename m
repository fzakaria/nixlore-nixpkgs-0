From: "Ayush Pramanik" <ayushpramanik399@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] (review-heatmap): lint
Date: Sat, 02 Aug 2025 02:39:33 +0000
Message-ID: <430270.patch.48c61741b79e@nixpkgs.nixlore.dev>
In-Reply-To: <430270@nixpkgs.nixlore.dev>
References: <430270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430270/commits/48c61741b79eb935bbd22b40bc564d08cd5664fa
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lint file using `fmt` to pass PR checks
---
 pkgs/games/anki/addons/review-heatmap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/anki/addons/review-heatmap/default.nix b/pkgs/games/anki/addons/review-heatmap/default.nix
index 0709cd589f04..f3db8b636216 100644
--- a/pkgs/games/anki/addons/review-heatmap/default.nix
+++ b/pkgs/games/anki/addons/review-heatmap/default.nix
@@ -11,15 +11,15 @@ anki-utils.buildAnkiAddon (finalAttrs: {
     owner = "glutanimate";
     repo = "review-heatmap";
     rev = finalAttrs.version;
-    sparseCheckout = ["src/addon"];
+    sparseCheckout = [ "src/addon" ];
     hash = "sha256-28DJq2l9DP8O6OsbNQCZ0pm4S6CQ3Yz0Vfvlj+iQw8Y=";
   };
   sourceRoot = "${finalAttrs.src.name}/src/addon";
-  passthru.updateScript = nix-update-script {};
+  passthru.updateScript = nix-update-script { };
   meta = {
     description = "Add a heatmap graph to Anki to visulaize your past and future card-review activity";
     homepage = "https://github.com/glutanimate/review-heatmap";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [dastarruer];
+    maintainers = with lib.maintainers; [ dastarruer ];
   };
 })
