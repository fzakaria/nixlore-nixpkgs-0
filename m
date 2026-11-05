From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] clightning: set meta.mainProgram
Date: Thu, 05 Nov 2026 08:13:20 +0000
Message-ID: <583510.patch.c19b3fe051bb@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/c19b3fe051bbbc672721e0e589f9dfaf20afc36d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightning/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 036e4160064e..d4553de9f21b 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -120,5 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "lightningd";
   };
 })
