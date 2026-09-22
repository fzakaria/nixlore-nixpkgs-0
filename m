From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-discord-rpc: remove lukaswrz from maintainers
Date: Tue, 22 Sep 2026 20:30:09 +0000
Message-ID: <565995.patch.3333155dd0ac@nixpkgs.nixlore.dev>
In-Reply-To: <565995@nixpkgs.nixlore.dev>
References: <565995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565995/commits/3333155dd0ac5cd32cdd799597ca01fb2a6eed65
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-discord-rpc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/music-discord-rpc/package.nix b/pkgs/by-name/mu/music-discord-rpc/package.nix
index a049e17f771b..b695baf82ba2 100644
--- a/pkgs/by-name/mu/music-discord-rpc/package.nix
+++ b/pkgs/by-name/mu/music-discord-rpc/package.nix
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/patryk-ku/music-discord-rpc";
     changelog = "https://github.com/patryk-ku/music-discord-rpc/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.lukaswrz ];
+    maintainers = [ ];
     mainProgram = "music-discord-rpc";
   };
 })
