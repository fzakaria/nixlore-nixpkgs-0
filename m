From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitcomet: 2.19.0 -> 2.19.2
Date: Thu, 04 Sep 2025 06:26:40 +0000
Message-ID: <440069.patch.4fdd2791bb43@nixpkgs.nixlore.dev>
In-Reply-To: <440069@nixpkgs.nixlore.dev>
References: <440069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440069/commits/4fdd2791bb434dc22be8ac0fd1bae624f777c42b
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcomet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bitcomet/package.nix b/pkgs/by-name/bi/bitcomet/package.nix
index d0b545bb9e59..515c995451b9 100644
--- a/pkgs/by-name/bi/bitcomet/package.nix
+++ b/pkgs/by-name/bi/bitcomet/package.nix
@@ -13,7 +13,7 @@
 
 let
   pname = "bitcomet";
-  version = "2.19.0";
+  version = "2.19.2";
 
   meta = {
     homepage = "https://www.bitcomet.com";
@@ -45,8 +45,8 @@ let
       fetchurl {
         url = "https://download.bitcomet.com/linux/${arch}/BitComet-${version}-${arch}.deb";
         hash = selectSystem {
-          x86_64-linux = "sha256-GLAtULjPaYJVsp9eQp4gGMrtV79iEwuq41YBeJ8KM8o=";
-          aarch64-linux = "sha256-jaF8435sKlkJtXLwfUDaN1GJ8g9lCekBvEcMzHRjXAs=";
+          x86_64-linux = "sha256-26hpKNCetqV0whfzNo950EAmK+LKC1RsN5f/9HU9zKs=";
+          aarch64-linux = "sha256-VrrjQ4dcj0XL2xmNspo2mJ+3BVy9vKyVw6QaHkha0LY=";
         };
       };
 
