From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdftag: adopt
Date: Mon, 16 Nov 2026 20:36:45 +0000
Message-ID: <589163.patch.dd143f1bfd8d@nixpkgs.nixlore.dev>
In-Reply-To: <589163@nixpkgs.nixlore.dev>
References: <589163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589163/commits/dd143f1bfd8d59d00902faec85bfa3cdacaf1787
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdftag/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pd/pdftag/package.nix b/pkgs/by-name/pd/pdftag/package.nix
index 53f1cc8a3d9c..a8d27758dea4 100644
--- a/pkgs/by-name/pd/pdftag/package.nix
+++ b/pkgs/by-name/pd/pdftag/package.nix
@@ -43,5 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
     mainProgram = "pdftag";
+    maintainers = with lib.maintainers; [ samirbgno ];
   };
 })
