From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xstdcmap: 1.0.5 -> 1.0.6
Date: Tue, 14 Jul 2026 19:27:26 +0000
Message-ID: <541915.patch.a979d141846f@nixpkgs.nixlore.dev>
In-Reply-To: <541915@nixpkgs.nixlore.dev>
References: <541915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541915/commits/a979d141846fe89e9d3251026e705d68a014cf9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xstdcmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xs/xstdcmap/package.nix b/pkgs/by-name/xs/xstdcmap/package.nix
index e47334435472..5fb740be141e 100644
--- a/pkgs/by-name/xs/xstdcmap/package.nix
+++ b/pkgs/by-name/xs/xstdcmap/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xstdcmap";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xstdcmap-${finalAttrs.version}.tar.xz";
-    hash = "sha256-NlhH43k5hJnsmtmimcxHoNbn/rqVRt/U5bQiIEtawYA=";
+    hash = "sha256-BioVcidpeZUk7uVC/IKud49awYC2GCldkT80lisTT/4=";
   };
 
   strictDeps = true;
