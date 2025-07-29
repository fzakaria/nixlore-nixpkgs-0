From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tui-journal: Remove useFetchCargoVendor
Date: Tue, 29 Jul 2025 11:44:26 +0000
Message-ID: <429326.patch.137d1af725ca@nixpkgs.nixlore.dev>
In-Reply-To: <429326@nixpkgs.nixlore.dev>
References: <429326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429326/commits/137d1af725ca3ecf169c70fd1fff09aa52fa5568
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is 398b16e16cc6 partially cherry-picked for only tui-journal.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/tu/tui-journal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tu/tui-journal/package.nix b/pkgs/by-name/tu/tui-journal/package.nix
index a81388e1a4ea..6311b8b6a84f 100644
--- a/pkgs/by-name/tu/tui-journal/package.nix
+++ b/pkgs/by-name/tu/tui-journal/package.nix
@@ -19,7 +19,6 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-hZpS0r3ky18XtDj4x8croKAZ+css1NmVy98NUuhtR/s=";
   };
 
-  useFetchCargoVendor = true;
   cargoHash = "sha256-XsrHNzTiYWqTDV9+soY5oC4UoE5OBC7Ow7qir2dKV/A=";
 
   nativeBuildInputs = [
