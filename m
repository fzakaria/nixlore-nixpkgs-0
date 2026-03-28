From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carps-cups: mark as broken on darwin
Date: Sat, 28 Mar 2026 06:51:08 +0000
Message-ID: <504301.patch.29cc00f58e57@nixpkgs.nixlore.dev>
In-Reply-To: <504301@nixpkgs.nixlore.dev>
References: <504301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504301/commits/29cc00f58e5745ce1167ae5f2bf4ad527f3b2c2d
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carps-cups/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/carps-cups/package.nix b/pkgs/by-name/ca/carps-cups/package.nix
index 15d52616d8ec..efed07a5e156 100644
--- a/pkgs/by-name/ca/carps-cups/package.nix
+++ b/pkgs/by-name/ca/carps-cups/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation {
     description = "CUPS Linux drivers for Canon printers";
     homepage = "https://www.canon.com/";
     license = lib.licenses.gpl3Plus;
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       ewok
     ];
