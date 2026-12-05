From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasticity: 26.2.9 -> 26.2.13
Date: Sat, 05 Dec 2026 17:02:00 +0000
Message-ID: <598024.patch.9377fc2572c9@nixpkgs.nixlore.dev>
In-Reply-To: <598024@nixpkgs.nixlore.dev>
References: <598024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598024/commits/9377fc2572c9ab13f772181c568842cb6215c9a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index 79c2f72b56dd..909545755f37 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -41,11 +41,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "plasticity";
-  version = "26.2.9";
+  version = "26.2.13";
 
   src = fetchurl {
     url = "https://github.com/nkallen/plasticity/releases/download/v${version}/Plasticity-${version}-1.x86_64.rpm";
-    hash = "sha256-eQUgd1NzVpe/hvQD7OptbBb/a6HEULg6OlI2948oVSw=";
+    hash = "sha256-v2DKU6XOpjZUz3oiNjBtLI97UpmNApOVnIpDVD6abdU=";
   };
 
   passthru.updateScript = ./update.sh;
