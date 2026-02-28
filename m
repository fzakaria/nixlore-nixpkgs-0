From: "Nathan Gill" <nathan.j.gill@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nethack: add maintainer olduser101
Date: Sat, 28 Feb 2026 22:11:18 +0000
Message-ID: <495328.patch.4f2e92937c5b@nixpkgs.nixlore.dev>
In-Reply-To: <495328@nixpkgs.nixlore.dev>
References: <495328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495328/commits/4f2e92937c5b0c054885fa4d8cf2612518af62f6
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nethack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
index e8bfefd11403..6a03396657a6 100644
--- a/pkgs/by-name/ne/nethack/package.nix
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -241,7 +241,7 @@ stdenvUsed.mkDerivation (finalAttrs: {
     homepage = "http://nethack.org/";
     license = lib.licenses.ngpl;
     platforms = if x11Mode then lib.platforms.linux else lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ olduser101 ];
     mainProgram = "nethack";
     broken = if qtMode then stdenv.hostPlatform.isDarwin else false;
   };
