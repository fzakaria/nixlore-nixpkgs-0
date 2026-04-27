From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colmapWithCuda: 4.0.3 -> 4.0.4
Date: Mon, 27 Apr 2026 16:00:29 +0000
Message-ID: <514086.patch.87412d854885@nixpkgs.nixlore.dev>
In-Reply-To: <514086@nixpkgs.nixlore.dev>
References: <514086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514086/commits/87412d8548852d621a6b2b10dfe97fb4fa6e28b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colmap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
index baf0b23fb91c..cd776456ed25 100644
--- a/pkgs/by-name/co/colmap/package.nix
+++ b/pkgs/by-name/co/colmap/package.nix
@@ -101,7 +101,7 @@ let
   ];
 in
 stdenv'.mkDerivation {
-  version = "4.0.3";
+  version = "4.0.4";
   pname = "colmap";
   src = fetchFromGitHub {
     owner = "colmap";
