From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pharo: adopt
Date: Sun, 08 Nov 2026 03:11:32 +0000
Message-ID: <584815.patch.bc715caffe61@nixpkgs.nixlore.dev>
In-Reply-To: <584815@nixpkgs.nixlore.dev>
References: <584815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584815/commits/bc715caffe61694e86a3f1242f8f0f2ad3dabf9c
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/pharo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ph/pharo/package.nix b/pkgs/by-name/ph/pharo/package.nix
index 685df32da246..3d3f0a20cb1b 100644
--- a/pkgs/by-name/ph/pharo/package.nix
+++ b/pkgs/by-name/ph/pharo/package.nix
@@ -117,5 +117,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     mainProgram = "pharo";
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ samirbgno ];
   };
 })
