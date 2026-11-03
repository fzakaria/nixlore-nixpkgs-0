From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] miro: add meta.changelog
Date: Tue, 03 Nov 2026 12:34:43 +0000
Message-ID: <582667.patch.8de86524fb7b@nixpkgs.nixlore.dev>
In-Reply-To: <582667@nixpkgs.nixlore.dev>
References: <582667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582667/commits/8de86524fb7b244370e1ec3de6d9c6420c64e9c3
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miro/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/miro/package.nix b/pkgs/by-name/mi/miro/package.nix
index 0d5b0fdcd948..6f93b43bae7c 100644
--- a/pkgs/by-name/mi/miro/package.nix
+++ b/pkgs/by-name/mi/miro/package.nix
@@ -86,6 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Native PDF viewer (Wayland/X11) with configurable keybindings";
     homepage = "https://github.com/vincent-uden/miro";
+    changelog = "https://github.com/vincent-uden/miro/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ yiyu ];
     mainProgram = "miro-pdf";
