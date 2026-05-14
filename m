From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sketchybar: add meta.changelog
Date: Thu, 14 May 2026 14:30:55 +0000
Message-ID: <520112.patch.0a1a7a37b6a2@nixpkgs.nixlore.dev>
In-Reply-To: <520112@nixpkgs.nixlore.dev>
References: <520112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520112/commits/0a1a7a37b6a2968b86f9d2085a5ab2d4d68bd92a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/sketchybar/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sk/sketchybar/package.nix b/pkgs/by-name/sk/sketchybar/package.nix
index d1b47969597e..ed99cf1d9bb3 100644
--- a/pkgs/by-name/sk/sketchybar/package.nix
+++ b/pkgs/by-name/sk/sketchybar/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Highly customizable macOS status bar replacement";
     homepage = "https://github.com/FelixKratz/SketchyBar";
+    changelog = "https://github.com/FelixKratz/SketchyBar/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     mainProgram = "sketchybar";
     maintainers = with lib.maintainers; [
