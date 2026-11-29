From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass: 1.43.0 -> 1.44.1
Date: Sun, 29 Nov 2026 15:17:35 +0000
Message-ID: <595077.patch.1e5afff103c8@nixpkgs.nixlore.dev>
In-Reply-To: <595077@nixpkgs.nixlore.dev>
References: <595077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595077/commits/1e5afff103c8da839b7e0bcb9fcf40bf996999bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
index 2b8a01fc5ce5..c34a255be41d 100644
--- a/pkgs/by-name/pr/proton-pass/package.nix
+++ b/pkgs/by-name/pr/proton-pass/package.nix
@@ -10,17 +10,17 @@
 }:
 let
   pname = "proton-pass";
-  version = "1.43.0";
+  version = "1.44.1";
 
   passthru = {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://proton.me/download/pass/linux/x64/proton-pass_${version}_amd64.deb";
-        hash = "sha256-n7fBG3VkIcAkgwVqMzL5qRwbyyX6VH85sygYI3lUTY4=";
+        hash = "sha256-sVAOd0rBYOFO8WL5CqKTyAkyev+aXKtODTivwfLCFag=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://proton.me/download/pass/macos/ProtonPass_${version}.dmg";
-        hash = "sha256-+dtkShLEgeG3/iNf+xFA5LTKNuVKUC/lcZLcA9Dulyc=";
+        hash = "sha256-Tg2/TdSQfedIKG4r1sQ908MGYTM0FKcT7zTG/3/zV54=";
       };
     };
     updateScript = writeShellScript "update-proton-pass" ''
