From: =?utf-8?q?Berk_=C3=96zk=C3=BCt=C3=BCk?= <berk@ozkutuk.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scid-vs-pc: set mainProgram
Date: Mon, 21 Jul 2025 20:47:13 +0000
Message-ID: <427244.patch.f37627ac37a9@nixpkgs.nixlore.dev>
In-Reply-To: <427244@nixpkgs.nixlore.dev>
References: <427244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427244/commits/f37627ac37a9f87fbc15cb9d63e119e393bdc5aa
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scid-vs-pc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/scid-vs-pc/package.nix b/pkgs/by-name/sc/scid-vs-pc/package.nix
index 13853d0f09a6..78d96761773f 100644
--- a/pkgs/by-name/sc/scid-vs-pc/package.nix
+++ b/pkgs/by-name/sc/scid-vs-pc/package.nix
@@ -64,6 +64,7 @@ tcl.mkTclDerivation rec {
     description = "Chess database with play and training functionality";
     homepage = "https://scidvspc.sourceforge.net/";
     license = lib.licenses.gpl2Only;
+    mainProgram = "scid";
     maintainers = [ maintainers.paraseba ];
     platforms = lib.platforms.linux;
   };
