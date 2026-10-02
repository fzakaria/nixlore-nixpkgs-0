From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass: 1.40.2 -> 1.41.1
Date: Fri, 02 Oct 2026 06:27:47 +0000
Message-ID: <569316.patch.33253f10138d@nixpkgs.nixlore.dev>
In-Reply-To: <569316@nixpkgs.nixlore.dev>
References: <569316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569316/commits/33253f10138d10604e477b9e205a059f541b9a59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
index d5ad28fdee18..76b42a0ed674 100644
--- a/pkgs/by-name/pr/proton-pass/package.nix
+++ b/pkgs/by-name/pr/proton-pass/package.nix
@@ -10,17 +10,17 @@
 }:
 let
   pname = "proton-pass";
-  version = "1.40.2";
+  version = "1.41.1";
 
   passthru = {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://proton.me/download/pass/linux/x64/proton-pass_${version}_amd64.deb";
-        hash = "sha256-NHpQ1eftyKrysqQ41XGfAbHEUZ7hjarTyOIBpsF2Vho=";
+        hash = "sha256-vQLZtWAitEgADCsL43cafWYkZy+uvDO3FGyxd3XmXog=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://proton.me/download/pass/macos/ProtonPass_${version}.dmg";
-        hash = "sha256-+33eXc988leX22ByXGST9w9vsUcrD+PP8eUaoHtWDKI=";
+        hash = "sha256-lUUUj6wbWdo3d/wYRZ8DtwxAYMqM4oJC3cpfNbF/g6M=";
       };
     };
     updateScript = writeShellScript "update-proton-pass" ''
