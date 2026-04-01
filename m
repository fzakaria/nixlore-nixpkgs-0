From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauc: 1.15.1 -> 1.15.2
Date: Wed, 01 Apr 2026 07:19:57 +0000
Message-ID: <505629.patch.0c879e0926f3@nixpkgs.nixlore.dev>
In-Reply-To: <505629@nixpkgs.nixlore.dev>
References: <505629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505629/commits/0c879e0926f3353325e5ae3499cb1018d6a98c21
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rauc/rauc/releases/tag/v1.15.2

Manual backport of fb352e63da110aaa61cb1e381f64c0348172681a ("rauc:
1.15.1 -> 1.15.2") from master.

Not-cherry-picked-because: Cherry-pick fails because of rec/finalAttrs
change on master
---
 pkgs/by-name/ra/rauc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rauc/package.nix b/pkgs/by-name/ra/rauc/package.nix
index 7116fc3791f5..92caa063dac6 100644
--- a/pkgs/by-name/ra/rauc/package.nix
+++ b/pkgs/by-name/ra/rauc/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rauc";
-  version = "1.15.1";
+  version = "1.15.2";
 
   src = fetchFromGitHub {
     owner = "rauc";
     repo = "rauc";
     rev = "v${version}";
-    sha256 = "sha256-aGJj1Vm1gznZBnoGkfbJlhGAUrP5JAMgEL8L+8UL9LY=";
+    sha256 = "sha256-wWj4tOUFVn+dgt4741YPF0+x85wRb46DM9lGLNon03Q=";
   };
 
   enableParallelBuilding = true;
