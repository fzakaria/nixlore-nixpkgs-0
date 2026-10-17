From: "oliwia" <oliwia@kanden.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stasis: update license
Date: Sat, 17 Oct 2026 12:05:26 +0000
Message-ID: <575224.patch.0b884fab4218@nixpkgs.nixlore.dev>
In-Reply-To: <575224@nixpkgs.nixlore.dev>
References: <575224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575224/commits/0b884fab4218a689498e95825942c60b3a3678ad
X-GitHub-Login: kkanden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stasis/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stasis/package.nix b/pkgs/by-name/st/stasis/package.nix
index 366922400677..75047a3a4817 100644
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
