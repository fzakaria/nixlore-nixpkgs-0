From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass: 1.42.0 -> 1.43.0
Date: Fri, 06 Nov 2026 05:15:07 +0000
Message-ID: <583872.patch.ead0d7a33364@nixpkgs.nixlore.dev>
In-Reply-To: <583872@nixpkgs.nixlore.dev>
References: <583872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583872/commits/ead0d7a33364cc4fb0d1d02ab434d192fc75b22c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
index 2644323e71dc..2b8a01fc5ce5 100644
--- a/pkgs/by-name/pr/proton-pass/package.nix
+++ b/pkgs/by-name/pr/proton-pass/package.nix
@@ -10,17 +10,17 @@
 }:
 let
   pname = "proton-pass";
-  version = "1.42.0";
+  version = "1.43.0";
 
   passthru = {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://proton.me/download/pass/linux/x64/proton-pass_${version}_amd64.deb";
-        hash = "sha256-Z8BduD3UzlrHhNZzeXmpvpJUqK9PCfENVkyX9xuVVWQ=";
+        hash = "sha256-n7fBG3VkIcAkgwVqMzL5qRwbyyX6VH85sygYI3lUTY4=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://proton.me/download/pass/macos/ProtonPass_${version}.dmg";
-        hash = "sha256-hd6ETJsj95cRfvdoBDVSRm3apFYYs14tWo4FFnXYjIA=";
+        hash = "sha256-+dtkShLEgeG3/iNf+xFA5LTKNuVKUC/lcZLcA9Dulyc=";
       };
     };
     updateScript = writeShellScript "update-proton-pass" ''
