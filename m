From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] fsarchiver: fix license
Date: Sat, 05 Sep 2026 01:59:41 +0000
Message-ID: <560078.patch.123b13cfaf5d@nixpkgs.nixlore.dev>
In-Reply-To: <560078@nixpkgs.nixlore.dev>
References: <560078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560078/commits/123b13cfaf5dde0eb047be9f5c4b0f160c9aa50c
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsarchiver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fs/fsarchiver/package.nix b/pkgs/by-name/fs/fsarchiver/package.nix
index b951dbac7625..443adc757edb 100644
--- a/pkgs/by-name/fs/fsarchiver/package.nix
+++ b/pkgs/by-name/fs/fsarchiver/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
       corrupt, you just loose the current file, not the whole archive.
     '';
     homepage = "https://www.fsarchiver.org/";
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.gpl2Only;
     maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "fsarchiver";
