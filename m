From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-tpm: mark as broken
Date: Sat, 05 Dec 2026 21:29:49 +0000
Message-ID: <598110.patch.ed8dcf773d47@nixpkgs.nixlore.dev>
In-Reply-To: <598110@nixpkgs.nixlore.dev>
References: <598110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598110/commits/ed8dcf773d473c60988f2d00c2dbe4d6363c634f
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-tpm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
index 558c3b1a91c9..c21d35d83c14 100644
--- a/pkgs/by-name/ag/age-plugin-tpm/package.nix
+++ b/pkgs/by-name/ag/age-plugin-tpm/package.nix
@@ -55,5 +55,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       sgo
     ];
+    broken = lib.versionAtLeast age.version "1.4"; # https://github.com/Foxboron/age-plugin-tpm/issues/51
   };
 })
