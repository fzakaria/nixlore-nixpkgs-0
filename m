From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qucsator-rf: 1.0.7 -> 1.0.8
Date: Thu, 10 Dec 2026 01:56:46 +0000
Message-ID: <600123.patch.58212e468644@nixpkgs.nixlore.dev>
In-Reply-To: <600123@nixpkgs.nixlore.dev>
References: <600123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600123/commits/58212e468644d6922adc8382046f2b077f14709d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qucsator-rf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qucsator-rf/package.nix b/pkgs/by-name/qu/qucsator-rf/package.nix
index c6712b77777d..55462959e7be 100644
--- a/pkgs/by-name/qu/qucsator-rf/package.nix
+++ b/pkgs/by-name/qu/qucsator-rf/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qucsator-rf";
-  version = "1.0.7";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "ra3xdh";
     repo = "qucsator_rf";
     rev = finalAttrs.version;
-    hash = "sha256-ZH26+FOiBaf20Od9HVHMG8ey0z6XKBnmzUyCjAKB0eM=";
+    hash = "sha256-ebgCoIHp4SzpEzF2dKxB66wbA6XDNdQArAsps2zxHS0=";
   };
 
   # Upstream forces NO_DEFAULT_PATH on APPLE
