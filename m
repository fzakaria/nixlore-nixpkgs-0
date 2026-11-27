From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fileshelter: add kamadorueda to maintainers
Date: Fri, 27 Nov 2026 23:34:13 +0000
Message-ID: <594389.patch.a4d0a99fb43a@nixpkgs.nixlore.dev>
In-Reply-To: <594389@nixpkgs.nixlore.dev>
References: <594389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594389/commits/a4d0a99fb43aa0b3519ab00de69ca0711b7068d9
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/fi/fileshelter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fileshelter/package.nix b/pkgs/by-name/fi/fileshelter/package.nix
index b56c99aaa2dd..6ecbf2734de3 100644
--- a/pkgs/by-name/fi/fileshelter/package.nix
+++ b/pkgs/by-name/fi/fileshelter/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/epoupon/fileshelter";
     description = "One-click file sharing web application";
     mainProgram = "fileshelter";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     license = lib.licenses.gpl3;
     platforms = [ "x86_64-linux" ];
   };
