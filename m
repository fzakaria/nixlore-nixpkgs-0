From: "Michael Serajnik" <dev@mser.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuxedo-rs: add mserajnik to maintainers
Date: Mon, 26 Oct 2026 14:40:26 +0000
Message-ID: <579253.patch.8e758d441aa6@nixpkgs.nixlore.dev>
In-Reply-To: <579253@nixpkgs.nixlore.dev>
References: <579253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579253/commits/8e758d441aa6d8de6052332cca0c7e90cf571a4f
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxedo-rs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tu/tuxedo-rs/package.nix b/pkgs/by-name/tu/tuxedo-rs/package.nix
index ab63ec33baae..210b0a671a01 100644
--- a/pkgs/by-name/tu/tuxedo-rs/package.nix
+++ b/pkgs/by-name/tu/tuxedo-rs/package.nix
@@ -43,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/AaronErhardt/tuxedo-rs";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
+      mserajnik
       xaverdh
     ];
     platforms = lib.platforms.linux;
