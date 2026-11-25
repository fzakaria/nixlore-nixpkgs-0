From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasticity: 26.2.6 -> 26.2.9
Date: Wed, 25 Nov 2026 18:41:41 +0000
Message-ID: <593221.patch.7cec6e9d8e59@nixpkgs.nixlore.dev>
In-Reply-To: <593221@nixpkgs.nixlore.dev>
References: <593221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593221/commits/7cec6e9d8e59f9ea044c5781ba0c424ba39d13cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index 07bf7ab5b66d..79c2f72b56dd 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -41,11 +41,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "plasticity";
-  version = "26.2.6";
+  version = "26.2.9";
 
   src = fetchurl {
     url = "https://github.com/nkallen/plasticity/releases/download/v${version}/Plasticity-${version}-1.x86_64.rpm";
-    hash = "sha256-MWW00vmOoKdooYOSTK0ZpuWfFDORxcBk8tKa2wzG1qw=";
+    hash = "sha256-eQUgd1NzVpe/hvQD7OptbBb/a6HEULg6OlI2948oVSw=";
   };
 
   passthru.updateScript = ./update.sh;
