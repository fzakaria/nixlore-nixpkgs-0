From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ares: add nadiaholmquist to maintainers
Date: Sun, 11 Jan 2026 12:43:01 +0000
Message-ID: <479010.patch.9b980f0ad0b0@nixpkgs.nixlore.dev>
In-Reply-To: <479010@nixpkgs.nixlore.dev>
References: <479010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479010/commits/9b980f0ad0b0d079bd7991c37951c8c287f9a37e
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ares/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ar/ares/package.nix b/pkgs/by-name/ar/ares/package.nix
index 2ba6f00617db..c292bf7117d8 100644
--- a/pkgs/by-name/ar/ares/package.nix
+++ b/pkgs/by-name/ar/ares/package.nix
@@ -119,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://ares-emu.net";
     description = "Open-source multi-system emulator with a focus on accuracy and preservation";
     license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ nadiaholmquist ];
     mainProgram = "ares";
     platforms = lib.platforms.unix;
   };
