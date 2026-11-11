From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bootvine: fix license
Date: Wed, 11 Nov 2026 14:20:14 +0000
Message-ID: <586741.patch.232198a36d24@nixpkgs.nixlore.dev>
In-Reply-To: <586741@nixpkgs.nixlore.dev>
References: <586741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586741/commits/232198a36d248c858d1fbffbf2e7997714272e67
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootvine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bootvine/package.nix b/pkgs/by-name/bo/bootvine/package.nix
index e21ace05e33c..31f65ef538f9 100644
--- a/pkgs/by-name/bo/bootvine/package.nix
+++ b/pkgs/by-name/bo/bootvine/package.nix
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://codeberg.org/wvhulle/bootvine/releases/tag/${finalAttrs.src.tag}";
     description = "Boot animation showing stages of systemd as a tree";
     homepage = "https://codeberg.org/wvhulle/bootvine";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "bootvine";
     maintainers = with lib.maintainers; [ wvhulle ];
     platforms = lib.platforms.linux;
