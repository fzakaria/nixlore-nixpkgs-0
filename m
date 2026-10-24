From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] niri: use tag from `src` for changelog url
Date: Sat, 24 Oct 2026 03:30:45 +0000
Message-ID: <578151.patch.a3736fda4a70@nixpkgs.nixlore.dev>
In-Reply-To: <578151@nixpkgs.nixlore.dev>
References: <578151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578151/commits/a3736fda4a701d6a33b5068500520f3be7730b1d
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index abae67253e53..38e9f9dda778 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -133,7 +133,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Scrollable-tiling Wayland compositor";
     homepage = "https://github.com/niri-wm/niri";
-    changelog = "https://github.com/niri-wm/niri/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/niri-wm/niri/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       sodiboo
