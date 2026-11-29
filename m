From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] muon: add maintainer evanwporter
Date: Sun, 29 Nov 2026 07:47:45 +0000
Message-ID: <594934.patch.2d457e6b5701@nixpkgs.nixlore.dev>
In-Reply-To: <594934@nixpkgs.nixlore.dev>
References: <594934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594934/commits/2d457e6b5701df8825e39f459dd639446a288051
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
index 11b389cfeb70..710441b8ca62 100644
--- a/pkgs/by-name/mu/muon/package.nix
+++ b/pkgs/by-name/mu/muon/package.nix
@@ -209,7 +209,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://muon.build";
     description = "Implementation of the meson build system in C99";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ evanwporter ];
     platforms = lib.platforms.unix;
     mainProgram = "muon";
   };
