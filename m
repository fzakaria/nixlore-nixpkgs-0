From: "0xda157" <da157@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gleam: update changelog link
Date: Tue, 05 May 2026 19:19:21 +0000
Message-ID: <516994.patch.1225bcbaa7cf@nixpkgs.nixlore.dev>
In-Reply-To: <516994@nixpkgs.nixlore.dev>
References: <516994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516994/commits/1225bcbaa7cf0383aa55492e2dd759511eaad2a7
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they only use CHANGELOG.md for unreleased changes
---
 pkgs/by-name/gl/gleam/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 1333f40d5a27..0db5b8368bad 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -78,7 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Statically typed language for the Erlang VM";
     mainProgram = "gleam";
     homepage = "https://gleam.run/";
-    changelog = "https://github.com/gleam-lang/gleam/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/gleam-lang/gleam/blob/v${finalAttrs.version}/changelog/v${lib.versions.majorMinor finalAttrs.version}.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       philtaken
