From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] samfirm-js: unset meta.platforms
Date: Sun, 01 Feb 2026 14:32:15 +0000
Message-ID: <485945.patch.6943ba26eb9b@nixpkgs.nixlore.dev>
In-Reply-To: <485945@nixpkgs.nixlore.dev>
References: <485945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485945/commits/6943ba26eb9b811aafe1ca2e7b77f4a5ecd6f1fa
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/sa/samfirm-js/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sa/samfirm-js/package.nix b/pkgs/by-name/sa/samfirm-js/package.nix
index 60aadeaf15b3..600d1f6d52aa 100644
--- a/pkgs/by-name/sa/samfirm-js/package.nix
+++ b/pkgs/by-name/sa/samfirm-js/package.nix
@@ -27,7 +27,6 @@ buildNpmPackage {
     description = "Program for downloading Samsung firmware";
     homepage = "https://github.com/DavidArsene/samfirm.js";
     license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ungeskriptet ];
     mainProgram = "samfirm-js";
   };
