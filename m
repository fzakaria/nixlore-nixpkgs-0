From: "Nicole Venner" <nvenner@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/by-name/em/emissary/package.nix
Date: Tue, 14 Apr 2026 17:18:58 +0000
Message-ID: <510027.patch.e375f3d7edd3@nixpkgs.nixlore.dev>
In-Reply-To: <510027@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027/commits/e375f3d7edd31f2e60517bbc78d3a21a9ebd69a5
X-GitHub-Login: cappuccinocosmico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: N4CH723HR3R <n4ch7@n3831.net>
---
 pkgs/by-name/em/emissary/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
index 980ed5a80ea7..b41ab670b87d 100644
--- a/pkgs/by-name/em/emissary/package.nix
+++ b/pkgs/by-name/em/emissary/package.nix
@@ -48,6 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/eepnet/emissary/releases/tag/${finalAttrs.version}";
     description = "Rust implementation of the I2P protocol stack";
     homepage = "https://eepnet.github.io/emissary/";
+    changelog = "https://github.com/eepnet/emissary/releases";
     license = lib.licenses.mit; # https://github.com/eepnet/emissary/blob/master/LICENSE (found an apache2 as well but thats for https://github.com/eepnet/emissary/commit/c4a1c849ebfceba892adce53f512f1f099721de2)
     mainProgram = "emissary-cli";
     maintainers = [
