From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.volumr: fix build
Date: Tue, 08 Dec 2026 09:42:41 +0000
Message-ID: <599145.patch.2d012e92f30f@nixpkgs.nixlore.dev>
In-Reply-To: <599145@nixpkgs.nixlore.dev>
References: <599145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599145/commits/2d012e92f30f638671b15e222269feb391ffdbb2
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..f906fcf3ee29 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1970,6 +1970,7 @@ let
       zlib
     ];
     vdiffr = [ pkgs.libpng ];
+    volumr = [ pkgs.zlib ];
     webp = [ pkgs.libwebp ];
     websocket = [ pkgs.openssl ];
     writexl = with pkgs; [ zlib ];
