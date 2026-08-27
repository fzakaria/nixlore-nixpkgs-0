From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] voxtype: add pbek as maintainer
Date: Thu, 27 Aug 2026 19:25:47 +0000
Message-ID: <557139.patch.d920f8112a72@nixpkgs.nixlore.dev>
In-Reply-To: <557139@nixpkgs.nixlore.dev>
References: <557139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557139/commits/d920f8112a72cee1addde577b478d0268c2f5925
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 pkgs/by-name/vo/voxtype/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index ab0ec524c6c6..24fbd380c194 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -173,7 +173,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     downloadPage = "https://voxtype.io/download/";
     changelog = "https://github.com/peteonrails/voxtype/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ DuskyElf ];
+    maintainers = with lib.maintainers; [
+      DuskyElf
+      pbek
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "voxtype";
   };
