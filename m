From: "oliwia" <oliwia@kanden.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stasis: update license
Date: Sun, 18 Oct 2026 23:27:44 +0000
Message-ID: <575789.patch.14cc16277dab@nixpkgs.nixlore.dev>
In-Reply-To: <575789@nixpkgs.nixlore.dev>
References: <575789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575789/commits/14cc16277dabfe55efc3136833c1adac6f027f02
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stasis/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stasis/package.nix b/pkgs/by-name/st/stasis/package.nix
index ecb4c6b134c0..d51343fcb9c2 100644
--- a/pkgs/by-name/st/stasis/package.nix
+++ b/pkgs/by-name/st/stasis/package.nix
@@ -57,7 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     homepage = "https://github.com/saltnpepper97/stasis";
     changelog = "https://github.com/saltnpepper97/stasis/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
+    license = with lib.licenses; [
+      gpl3Only
+      agpl3Only
+    ];
     maintainers = with lib.maintainers; [ nartsiss ];
     platforms = lib.platforms.linux;
     mainProgram = "stasis";
