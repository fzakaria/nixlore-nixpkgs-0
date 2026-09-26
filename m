From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bacon: add GaetanLepage as maintainer
Date: Sat, 26 Sep 2026 13:50:51 +0000
Message-ID: <567166.patch.e726f8c33395@nixpkgs.nixlore.dev>
In-Reply-To: <567166@nixpkgs.nixlore.dev>
References: <567166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567166/commits/e726f8c33395c32fc77404cc09a16fa235757c5a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bacon/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/bacon/package.nix b/pkgs/by-name/ba/bacon/package.nix
index d22077a200c0..208d89f456f3 100644
--- a/pkgs/by-name/ba/bacon/package.nix
+++ b/pkgs/by-name/ba/bacon/package.nix
@@ -87,6 +87,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       FlorianFranzen
+      GaetanLepage
       matthiasbeyer
     ];
   };
