From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squeekboard: set mainProgram
Date: Thu, 08 Oct 2026 12:30:30 +0000
Message-ID: <571701.patch.e9094661a32b@nixpkgs.nixlore.dev>
In-Reply-To: <571701@nixpkgs.nixlore.dev>
References: <571701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571701/commits/e9094661a32b3320b2d360cdeaea6e78c866bbcc
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for #558022
---
 pkgs/by-name/sq/squeekboard/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sq/squeekboard/package.nix b/pkgs/by-name/sq/squeekboard/package.nix
index 0b1bda31391c..a6fb195a3210 100644
--- a/pkgs/by-name/sq/squeekboard/package.nix
+++ b/pkgs/by-name/sq/squeekboard/package.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.gnome.org/World/Phosh/squeekboard";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ artturin ];
+    mainProgram = "squeekboard";
     platforms = lib.platforms.linux;
   };
 }
