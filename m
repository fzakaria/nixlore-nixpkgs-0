From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] plasticity: 26.2.4 -> 26.2.6
Date: Sat, 14 Nov 2026 01:43:27 +0000
Message-ID: <587931.patch.5a169b317929@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/5a169b317929e4523af56fc806dacc8138c088d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index a88f09c11ec0..07bf7ab5b66d 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -41,11 +41,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "plasticity";
-  version = "26.2.4";
+  version = "26.2.6";
 
   src = fetchurl {
     url = "https://github.com/nkallen/plasticity/releases/download/v${version}/Plasticity-${version}-1.x86_64.rpm";
-    hash = "sha256-P47QGKW+RTbVN+ZJy8njx8Q2mJirZ0WFzFe3zGqoDv4=";
+    hash = "sha256-MWW00vmOoKdooYOSTK0ZpuWfFDORxcBk8tKa2wzG1qw=";
   };
 
   passthru.updateScript = ./update.sh;
