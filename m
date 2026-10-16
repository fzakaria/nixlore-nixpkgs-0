From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cef-binary: strip debug infos
Date: Fri, 16 Oct 2026 12:44:29 +0000
Message-ID: <574830.patch.0bdcc4e32012@nixpkgs.nixlore.dev>
In-Reply-To: <574830@nixpkgs.nixlore.dev>
References: <574830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574830/commits/0bdcc4e32012d94e034d6d7182ea70457a28dec9
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cef-binary/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 2d2ef6d5b7bd..233460413970 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation {
     hash = selectSystem srcHashes;
   };
 
-  dontStrip = true;
+  stripDebugList = [ "Release" ];
 
   dontPatchELF = true;
 
