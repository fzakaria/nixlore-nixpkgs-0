From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] screen: add meta.mainProgram
Date: Sun, 04 Oct 2026 23:38:40 +0000
Message-ID: <570318.patch.56e4c59f890d@nixpkgs.nixlore.dev>
In-Reply-To: <570318@nixpkgs.nixlore.dev>
References: <570318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570318/commits/56e4c59f890d2d63142a1710fbc2b6405f566a90
X-GitHub-Login: kafu-densha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/screen/package.nix b/pkgs/by-name/sc/screen/package.nix
index afc2a0278ea2..af056715d7d2 100644
--- a/pkgs/by-name/sc/screen/package.nix
+++ b/pkgs/by-name/sc/screen/package.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
     platforms = lib.platforms.unix;
+    mainProgram = "screen";
     maintainers = [ ];
   };
 })
