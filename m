From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] quartus-prime-lite: add Mop-u as a maintainer
Date: Wed, 07 Oct 2026 12:26:52 +0000
Message-ID: <571297.patch.a5baa6a48b2a@nixpkgs.nixlore.dev>
In-Reply-To: <571297@nixpkgs.nixlore.dev>
References: <571297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571297/commits/a5baa6a48b2a4ce22cfe4b520a98b7c768a80426
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartus-prime-lite/quartus.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index c87343591a8c..1d87ac26bf6f 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -157,6 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
       kwohlfahrt
       zainkergaye
       doronbehar
+      Mop-u
     ];
   };
 })
