From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbpfan: 2.4.0 -> 2.5.0
Date: Tue, 17 Nov 2026 18:09:05 +0000
Message-ID: <589602.patch.03ffa7d275cc@nixpkgs.nixlore.dev>
In-Reply-To: <589602@nixpkgs.nixlore.dev>
References: <589602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589602/commits/03ffa7d275ccd3c1f0be4188dcd6b83edb2e3f0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbpfan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mb/mbpfan/package.nix b/pkgs/by-name/mb/mbpfan/package.nix
index 10431052d0ae..43c9ed05e557 100644
--- a/pkgs/by-name/mb/mbpfan/package.nix
+++ b/pkgs/by-name/mb/mbpfan/package.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mbpfan";
-  version = "2.4.0";
+  version = "2.5.0";
   src = fetchFromGitHub {
     owner = "linux-on-mac";
     repo = "mbpfan";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-F9IWUcILOuLn5K4zRSU5jn+1Wk1xy0CONSI6JTXU2pA=";
+    sha256 = "sha256-ep3JFFZD2l6gynUohXPtl7VJmfm6sAU5k5SWPPjUcSE=";
   };
   installPhase = ''
     mkdir -p $out/bin $out/etc
