From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dness: 0.6.0 -> 0.6.1
Date: Tue, 03 Nov 2026 11:05:07 +0000
Message-ID: <582638.patch.52bb37822f2c@nixpkgs.nixlore.dev>
In-Reply-To: <582638@nixpkgs.nixlore.dev>
References: <582638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582638/commits/52bb37822f2cbd1187700c1f3c5144f70ec9b856
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dness/package.nix b/pkgs/by-name/dn/dness/package.nix
index c193a0f7f67a..63ba228a1a59 100644
--- a/pkgs/by-name/dn/dness/package.nix
+++ b/pkgs/by-name/dn/dness/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dness";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "nickbabcock";
     repo = "dness";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Znlygpq0EetCLjtZC39ksaVFeuwMmqI5FhHxsliw+oE=";
+    hash = "sha256-X1aV23EJRkms3Hfk/UAwnnnDSVwZucxp0KYXCTaF8ko=";
   };
 
-  cargoHash = "sha256-2NT67tVMI511iISDln3p66Ls8XSLze0JSQZ50/s24tM=";
+  cargoHash = "sha256-WN5sgeBIlF8YIE7xvHI/V14ewyroQZP+v4oFALnu9xo=";
 
   doCheck = false; # Many tests require network access
 
