From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jujutsu: add GraysonTinker as maintainer
Date: Wed, 01 Jul 2026 00:20:54 +0000
Message-ID: <537239.patch.90da9fceb6d2@nixpkgs.nixlore.dev>
In-Reply-To: <537239@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239/commits/90da9fceb6d28e094b3184ec75150aafe6ea4201
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index c8da060e028f..780b5eaa0a3e 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -90,6 +90,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       thoughtpolice
       emily
       bbigras
+      graysontinker
     ];
     mainProgram = "jj";
   };
