From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] hunspell: Add meta.identifiers.cpeParts
Date: Sat, 14 Nov 2026 01:43:35 +0000
Message-ID: <587931.patch.fadfcc642c81@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/fadfcc642c81cc46de68816a7752dc358937da18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hu/hunspell/package.nix b/pkgs/by-name/hu/hunspell/package.nix
index 5addf391fe39..58fa3a3ccfbf 100644
--- a/pkgs/by-name/hu/hunspell/package.nix
+++ b/pkgs/by-name/hu/hunspell/package.nix
@@ -101,6 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "hunspell";
     platforms = lib.platforms.all;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "hunspell_project" finalAttrs.version;
     pkgConfigModules = [ "hunspell" ];
   };
 })
