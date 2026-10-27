From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuxedo-rs: remove xaverdh from maintainers
Date: Tue, 27 Oct 2026 06:27:38 +0000
Message-ID: <579555.patch.cb35f2450285@nixpkgs.nixlore.dev>
In-Reply-To: <579555@nixpkgs.nixlore.dev>
References: <579555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579555/commits/cb35f24502858ac7c61ae1f6509574d997a74c85
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxedo-rs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxedo-rs/package.nix b/pkgs/by-name/tu/tuxedo-rs/package.nix
index 210b0a671a01..86b978582be3 100644
--- a/pkgs/by-name/tu/tuxedo-rs/package.nix
+++ b/pkgs/by-name/tu/tuxedo-rs/package.nix
@@ -44,7 +44,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       mserajnik
-      xaverdh
     ];
     platforms = lib.platforms.linux;
     mainProgram = "tailor";
