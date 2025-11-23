From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blackbox-terminal: remove linsui from maintainers
Date: Sun, 23 Nov 2025 19:31:43 +0000
Message-ID: <464357.patch.aeec8acbc83c@nixpkgs.nixlore.dev>
In-Reply-To: <464357@nixpkgs.nixlore.dev>
References: <464357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464357/commits/aeec8acbc83c0838d1267bc8f27c44360ed5e04c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackbox-terminal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bl/blackbox-terminal/package.nix b/pkgs/by-name/bl/blackbox-terminal/package.nix
index 03c8e47ed744..88d9aa36fa1c 100644
--- a/pkgs/by-name/bl/blackbox-terminal/package.nix
+++ b/pkgs/by-name/bl/blackbox-terminal/package.nix
@@ -69,7 +69,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       chuangzhu
-      linsui
     ];
     mainProgram = "blackbox";
     platforms = lib.platforms.linux;
