From: "Jory Severijnse" <jory@severijnse.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cfait: add changelog
Date: Sat, 17 Oct 2026 11:59:02 +0000
Message-ID: <575223.patch.0277cfc4499f@nixpkgs.nixlore.dev>
In-Reply-To: <575223@nixpkgs.nixlore.dev>
References: <575223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575223/commits/0277cfc4499f849c7e9ab68cab8d71d7a5cb3271
X-GitHub-Login: JorySeverijnse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfait/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
index 6d8a62ccaa85..a2ae8a4f51e6 100644
--- a/pkgs/by-name/cf/cfait/package.nix
+++ b/pkgs/by-name/cf/cfait/package.nix
@@ -31,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Fast, offline-first CalDAV and local task manager";
     homepage = "https://git.disroot.org/trougnouf/cfait";
+    changelog = "https://git.disroot.org/trougnouf/cfait/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ JorySeverijnse ];
     mainProgram = "cfait";
