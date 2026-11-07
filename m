From: "Baptiste Girardeau" <contact@bgirardeau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zmx: add baptiste0928 to maintainers
Date: Sat, 07 Nov 2026 00:29:27 +0000
Message-ID: <584216.patch.84fc6a6200c5@nixpkgs.nixlore.dev>
In-Reply-To: <584216@nixpkgs.nixlore.dev>
References: <584216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584216/commits/84fc6a6200c587a9d0dce9d5bc87f5f66f0f051c
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zm/zmx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zm/zmx/package.nix b/pkgs/by-name/zm/zmx/package.nix
index 3fcc24c32082..459624377987 100644
--- a/pkgs/by-name/zm/zmx/package.nix
+++ b/pkgs/by-name/zm/zmx/package.nix
@@ -102,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       dwt
       GabrielDougherty
+      baptiste0928
     ];
     mainProgram = "zmx";
     platforms = lib.platforms.unix;
