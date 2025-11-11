From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkcs11helper: adopt
Date: Tue, 11 Nov 2025 06:50:03 +0000
Message-ID: <460583.patch.4a3c6bd835a7@nixpkgs.nixlore.dev>
In-Reply-To: <460583@nixpkgs.nixlore.dev>
References: <460583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460583/commits/4a3c6bd835a7c077ee3b9f9e1300d25ea42635f0
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkcs11helper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pk/pkcs11helper/package.nix b/pkgs/by-name/pk/pkcs11helper/package.nix
index b7302e3d1df2..0b1725fcb755 100644
--- a/pkgs/by-name/pk/pkcs11helper/package.nix
+++ b/pkgs/by-name/pk/pkcs11helper/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
       bsd3
       gpl2Only
     ];
+    maintainers = with lib.maintainers; [ numinit ];
     description = "Library that simplifies the interaction with PKCS#11 providers";
     platforms = lib.platforms.unix;
   };
