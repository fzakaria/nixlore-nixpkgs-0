From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gap-full: 4.15.1 -> 4.16.1
Date: Tue, 02 Jun 2026 10:28:20 +0000
Message-ID: <527080.patch.069b712dd9a7@nixpkgs.nixlore.dev>
In-Reply-To: <527080@nixpkgs.nixlore.dev>
References: <527080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527080/commits/069b712dd9a7f82814c55bc86eebcdfff8e67e10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gap/package.nix b/pkgs/by-name/ga/gap/package.nix
index df79d66c0feb..a09405670634 100644
--- a/pkgs/by-name/ga/gap/package.nix
+++ b/pkgs/by-name/ga/gap/package.nix
@@ -71,11 +71,11 @@ in
 stdenv.mkDerivation rec {
   pname = "gap";
   # https://www.gap-system.org/Releases/
-  version = "4.15.1";
+  version = "4.16.1";
 
   src = fetchurl {
     url = "https://github.com/gap-system/gap/releases/download/v${version}/gap-${version}.tar.gz";
-    hash = "sha256-YEnVPpmxLiXC2EjbIaxKBjgKRv5MQVckPVVv4GkwBCw=";
+    hash = "sha256-330RbwPEJtrCS/fHbqEUFrKcWkjqwS+XgR2A7CFff2k=";
   };
 
   # remove all non-essential packages (which take up a lot of space)
