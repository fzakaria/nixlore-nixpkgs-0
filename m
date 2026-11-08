From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paps: add kamadorueda to maintainers
Date: Sun, 08 Nov 2026 08:52:29 +0000
Message-ID: <584866.patch.1573d5a94c4f@nixpkgs.nixlore.dev>
In-Reply-To: <584866@nixpkgs.nixlore.dev>
References: <584866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584866/commits/1573d5a94c4f9475d7854e4eaabddf726a672f28
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/pa/paps/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paps/package.nix b/pkgs/by-name/pa/paps/package.nix
index 24bd0c240c37..1a1bfa3c6e79 100644
--- a/pkgs/by-name/pa/paps/package.nix
+++ b/pkgs/by-name/pa/paps/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Pango to PostScript converter";
     homepage = "https://github.com/dov/paps";
     license = lib.licenses.lgpl2;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.linux;
     mainProgram = "paps";
   };
