From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] metis: add qbisi to maintainers
Date: Thu, 18 Sep 2025 16:15:19 +0000
Message-ID: <444054.patch.7f8cf3a9557f@nixpkgs.nixlore.dev>
In-Reply-To: <444054@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054/commits/7f8cf3a9557f08b266f13495259dea3439a4a757
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/metis/package.nix b/pkgs/by-name/me/metis/package.nix
index 9e744a05669e..22f1e51e273d 100644
--- a/pkgs/by-name/me/metis/package.nix
+++ b/pkgs/by-name/me/metis/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Serial graph partitioning and fill-reducing matrix ordering";
     homepage = "https://github.com/KarypisLab/METIS";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ qbisi ];
     platforms = lib.platforms.all;
   };
 })
