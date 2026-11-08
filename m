From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] triforce-lv2: add flokli and sempiternal-aurora to maintainers
Date: Sun, 08 Nov 2026 04:38:57 +0000
Message-ID: <584827.patch.9d85f8543747@nixpkgs.nixlore.dev>
In-Reply-To: <584827@nixpkgs.nixlore.dev>
References: <584827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584827/commits/9d85f854374796d0d1571089e425ef8df22b10bd
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triforce-lv2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
index ad159e001e03..212a2fdb0f09 100644
--- a/pkgs/by-name/tr/triforce-lv2/package.nix
+++ b/pkgs/by-name/tr/triforce-lv2/package.nix
@@ -52,6 +52,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
+      flokli
+      sempiternal-aurora
       yuka
     ];
     platforms = lib.platforms.linux;
