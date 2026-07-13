From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pwvucontrol: add ilkecan to maintainers
Date: Mon, 13 Jul 2026 12:41:10 +0000
Message-ID: <541435.patch.d345ca63cb7c@nixpkgs.nixlore.dev>
In-Reply-To: <541435@nixpkgs.nixlore.dev>
References: <541435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541435/commits/d345ca63cb7c2a29ec74cf3ad0e926e9ffd342c4
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwvucontrol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pw/pwvucontrol/package.nix b/pkgs/by-name/pw/pwvucontrol/package.nix
index 3cd727c0f4b0..ecd01f7ceeb6 100644
--- a/pkgs/by-name/pw/pwvucontrol/package.nix
+++ b/pkgs/by-name/pw/pwvucontrol/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       Guanran928
       johnrtitor
+      ilkecan
     ];
     mainProgram = "pwvucontrol";
     platforms = lib.platforms.linux;
