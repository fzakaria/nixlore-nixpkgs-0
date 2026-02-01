From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notion: test
Date: Sun, 01 Feb 2026 21:39:03 +0000
Message-ID: <486046.patch.8a871837c152@nixpkgs.nixlore.dev>
In-Reply-To: <486046@nixpkgs.nixlore.dev>
References: <486046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486046/commits/8a871837c1520c6519ddb829b0aadf3951aba137
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notion/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index b53dcd200445..9de488a4732b 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -31,14 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-L7WL8zn1Qkf5sqrhqZJqFe4B1l9ULXI3pt3Jpc87huk=";
   };
 
-  patches = [
-    # GCC 15 fix
-    (fetchpatch2 {
-      url = "https://github.com/raboof/notion/commit/89c92f49abfeae1168ad343d4f529a52d0edd78c.patch?full_index=1";
-      hash = "sha256-+4GGeY2j7B54Ffw5gFNpG4704Egc7rA6w5z0sZG8210=";
-    })
-  ];
-
   nativeBuildInputs = [
     gettext
     groff
