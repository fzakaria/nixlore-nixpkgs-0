From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2026.160.6555 -> 2026.188.6692
Date: Sat, 11 Jul 2026 22:01:20 +0000
Message-ID: <540873.patch.eb0cfed8db66@nixpkgs.nixlore.dev>
In-Reply-To: <540873@nixpkgs.nixlore.dev>
References: <540873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540873/commits/eb0cfed8db6633e8f0b39129d22f62951e304cd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twingate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index b0abdad761ed..2be9b8d73e3f 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "2026.160.6555";
+  version = "2026.188.6692";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-Sk2pALZtcraNpca6wkDiPCvWgU0hYlSeiwwszfZeKeM=";
+    hash = "sha256-aIrN85iLnOw8L9ijEPPMlajyZgd9t+37oq7QqkAg8pE=";
   };
 
   buildInputs = [
