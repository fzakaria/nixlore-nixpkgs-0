From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lsdvd: add booxter as maintainer
Date: Sun, 08 Nov 2026 00:38:43 +0000
Message-ID: <584774.patch.afeef9ac333d@nixpkgs.nixlore.dev>
In-Reply-To: <584774@nixpkgs.nixlore.dev>
References: <584774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584774/commits/afeef9ac333d81c656a02cfd8d4aeb602facd3a7
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsdvd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ls/lsdvd/package.nix b/pkgs/by-name/ls/lsdvd/package.nix
index 443d64d5a68b..4bb98bd4c013 100644
--- a/pkgs/by-name/ls/lsdvd/package.nix
+++ b/pkgs/by-name/ls/lsdvd/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://sourceforge.net/projects/lsdvd/";
     description = "Display information about audio, video, and subtitle tracks on a DVD";
     license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ booxter ];
     platforms = lib.platforms.unix;
     mainProgram = "lsdvd";
   };
