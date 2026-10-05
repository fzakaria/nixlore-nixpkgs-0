From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] screen: add meta.mainProgram
Date: Mon, 05 Oct 2026 00:08:54 +0000
Message-ID: <570325.patch.ae4202ab2464@nixpkgs.nixlore.dev>
In-Reply-To: <570325@nixpkgs.nixlore.dev>
References: <570325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570325/commits/ae4202ab2464aadf4b67e6477d3c82d47f7040af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56e4c59f890d2d63142a1710fbc2b6405f566a90)
---
 pkgs/by-name/sc/screen/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/screen/package.nix b/pkgs/by-name/sc/screen/package.nix
index 8d77c5e6eac8..2717db28c943 100644
--- a/pkgs/by-name/sc/screen/package.nix
+++ b/pkgs/by-name/sc/screen/package.nix
@@ -98,6 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
     platforms = lib.platforms.unix;
+    mainProgram = "screen";
     maintainers = [ ];
   };
 })
