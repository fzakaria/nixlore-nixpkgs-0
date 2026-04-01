From: "MogelijksMathijs" <79464596+CouldBeMathijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix: maintainer capitalization
Date: Wed, 01 Apr 2026 07:40:44 +0000
Message-ID: <505631.patch.23490edc78d8@nixpkgs.nixlore.dev>
In-Reply-To: <505631@nixpkgs.nixlore.dev>
References: <505631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505631/commits/23490edc78d81801e3537d3e69dcd0af14f91c94
X-GitHub-Login: CouldBeMathijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kw/kwin-effect-geometry-change/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kw/kwin-effect-geometry-change/package.nix b/pkgs/by-name/kw/kwin-effect-geometry-change/package.nix
index 4f00095dced8..7aeece9ec055 100644
--- a/pkgs/by-name/kw/kwin-effect-geometry-change/package.nix
+++ b/pkgs/by-name/kw/kwin-effect-geometry-change/package.nix
@@ -37,6 +37,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/peterfajdiga/kwin4_effect_geometry_change";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ CouldBeMathijs ];
+    maintainers = with lib.maintainers; [ couldbemathijs ];
   };
 })
