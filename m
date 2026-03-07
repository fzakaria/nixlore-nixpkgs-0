From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsm: 1.0.23 -> 1.0.24
Date: Sat, 07 Mar 2026 12:33:11 +0000
Message-ID: <497542.patch.ac26283caadf@nixpkgs.nixlore.dev>
In-Reply-To: <497542@nixpkgs.nixlore.dev>
References: <497542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497542/commits/ac26283caadf39cb44196a1944b3703b3513f65a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsm/package.nix b/pkgs/by-name/gs/gsm/package.nix
index 5e08a0556cbb..06f54d66a6f0 100644
--- a/pkgs/by-name/gs/gsm/package.nix
+++ b/pkgs/by-name/gs/gsm/package.nix
@@ -13,11 +13,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "gsm";
-  version = "1.0.23";
+  version = "1.0.24";
 
   src = fetchurl {
     url = "https://www.quut.com/gsm/gsm-${version}.tar.gz";
-    sha256 = "sha256-i3WRqFrJrc6FjyBTAF5rLrIMI7i4qGjf+ylpZF+jI8A=";
+    sha256 = "sha256-o8QMZHGSg4P0q/yy6PJAEqH1Yr4vF7jWchRdWYZoGpI=";
   };
 
   patchPhase = ''
