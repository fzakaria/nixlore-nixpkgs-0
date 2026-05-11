From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] balatro-mod-manager: add ryand56 as maintainer
Date: Mon, 11 May 2026 05:10:12 +0000
Message-ID: <518931.patch.7b7892e1b1cc@nixpkgs.nixlore.dev>
In-Reply-To: <518931@nixpkgs.nixlore.dev>
References: <518931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518931/commits/7b7892e1b1cc56f94fb8beb88fbbe6184f63f590
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balatro-mod-manager/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
index b23eb1e72286..6f9a59f26eb5 100644
--- a/pkgs/by-name/ba/balatro-mod-manager/package.nix
+++ b/pkgs/by-name/ba/balatro-mod-manager/package.nix
@@ -101,7 +101,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://balatro-mod-manager.dasguney.com/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.intersectLists lib.platforms.linux (lib.platforms.x86_64 ++ lib.platforms.aarch64);
-    maintainers = with lib.maintainers; [ mhdask ];
+    maintainers = with lib.maintainers; [
+      mhdask
+      ryand56
+    ];
     mainProgram = "BMM";
   };
 })
