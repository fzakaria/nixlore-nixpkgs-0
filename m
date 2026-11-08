From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fotowall: add arntanguy as maintainer
Date: Sun, 08 Nov 2026 12:35:02 +0000
Message-ID: <584934.patch.e21f4b70dc3b@nixpkgs.nixlore.dev>
In-Reply-To: <584934@nixpkgs.nixlore.dev>
References: <584934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584934/commits/e21f4b70dc3b7830c04470a4282ab140060f4ad1
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fotowall/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/fotowall/package.nix b/pkgs/by-name/fo/fotowall/package.nix
index 4ab4d8cb8542..f21b89e54d91 100644
--- a/pkgs/by-name/fo/fotowall/package.nix
+++ b/pkgs/by-name/fo/fotowall/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Pictures collage & creativity tool";
     homepage = "https://github.com/fotowall/fotowall";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.arntanguy ];
     platforms = lib.platforms.linux;
     mainProgram = "fotowall";
   };
