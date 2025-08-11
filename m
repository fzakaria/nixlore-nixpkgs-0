From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nugget-doom: fix meta.changelog url
Date: Mon, 11 Aug 2025 16:58:00 +0000
Message-ID: <432871.patch.8b34d067bb70@nixpkgs.nixlore.dev>
In-Reply-To: <432871@nixpkgs.nixlore.dev>
References: <432871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432871/commits/8b34d067bb70fc9f62277f30e608f339617cc432
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nugget-doom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nugget-doom/package.nix b/pkgs/by-name/nu/nugget-doom/package.nix
index 955e5404c66c..c2ef2f68d3a7 100644
--- a/pkgs/by-name/nu/nugget-doom/package.nix
+++ b/pkgs/by-name/nu/nugget-doom/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Doom source port forked from Woof! with additional features";
     homepage = "https://github.com/MrAlaux/Nugget-Doom";
-    changelog = "https://github.com/fabiangreffrath/woof/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/MrAlaux/Nugget-Doom/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ bandithedoge ];
     mainProgram = "nugget-doom";
