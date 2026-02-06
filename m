From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uiua: 0.17.3 -> 0.18.0
Date: Fri, 06 Feb 2026 18:06:36 +0000
Message-ID: <487712.patch.a5fb08e41f47@nixpkgs.nixlore.dev>
In-Reply-To: <487712@nixpkgs.nixlore.dev>
References: <487712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487712/commits/a5fb08e41f470d1bd9620894f3e1a05fec3c845f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/uiua-lang/uiua/blob/refs/tags/0.18.0/changelog.md
Diff: https://github.com/uiua-lang/uiua/compare/0.17.3...0.18.0
---
 pkgs/by-name/ui/uiua/stable.nix     | 6 +++---
 pkgs/by-name/ui/uiua386/package.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/stable.nix b/pkgs/by-name/ui/uiua/stable.nix
index 19917703bed0..4d20fce4691d 100644
--- a/pkgs/by-name/ui/uiua/stable.nix
+++ b/pkgs/by-name/ui/uiua/stable.nix
@@ -1,7 +1,7 @@
 rec {
-  version = "0.17.3";
+  version = "0.18.0";
   tag = version;
-  hash = "sha256-TiJAj+wBVb8Z9pnoscF65tB7flbk/XWW+7XrHlvIHeo=";
-  cargoHash = "sha256-smonKftOpGXy0WxI8Qqr0rTeI/pW6f+G4TxzoaEMsuc=";
+  hash = "sha256-049fEvLiRK2QfX6W0zCuL2QNACkBn0HmuGYjUGAWR1M=";
+  cargoHash = "sha256-rGWMhghlYaUupn2vqDxBEezgENH4GCXlf2RU3iRrmxo=";
   updateScript = ./update-stable.sh;
 }
diff --git a/pkgs/by-name/ui/uiua386/package.nix b/pkgs/by-name/ui/uiua386/package.nix
index f06d10f15635..56194ea1f892 100644
--- a/pkgs/by-name/ui/uiua386/package.nix
+++ b/pkgs/by-name/ui/uiua386/package.nix
@@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    install -Dm444 -t $out/share/fonts/truetype ./src/algorithm/Uiua386.ttf
+    install -Dm444 -t $out/share/fonts/truetype ./src/assets/Uiua386.ttf
 
     runHook postInstall
   '';
