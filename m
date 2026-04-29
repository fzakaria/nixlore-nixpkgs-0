From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] frawk: remove changelog
Date: Wed, 29 Apr 2026 18:41:34 +0000
Message-ID: <514815.patch.29899cf64ab8@nixpkgs.nixlore.dev>
In-Reply-To: <514815@nixpkgs.nixlore.dev>
References: <514815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514815/commits/29899cf64ab828abb9f09a7be2722b96805e4d46
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream barely has tags, and release notes (of which only two were
present) are the only source of changes
---
 pkgs/by-name/fr/frawk/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fr/frawk/package.nix b/pkgs/by-name/fr/frawk/package.nix
index 26a849e95420..b8c298ccc996 100644
--- a/pkgs/by-name/fr/frawk/package.nix
+++ b/pkgs/by-name/fr/frawk/package.nix
@@ -54,7 +54,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Small programming language for writing short programs processing textual data";
     mainProgram = "frawk";
     homepage = "https://github.com/ezrosent/frawk";
-    changelog = "https://github.com/ezrosent/frawk/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       mit # or
       asl20
