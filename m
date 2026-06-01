From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] indilib: 2.2.0 -> 2.2.2
Date: Mon, 01 Jun 2026 21:46:50 +0000
Message-ID: <526887.patch.8388569d8caa@nixpkgs.nixlore.dev>
In-Reply-To: <526887@nixpkgs.nixlore.dev>
References: <526887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526887/commits/8388569d8caa63e35ef39a5a9677abbfab433d69
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/astronomy/indilib/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index a4b8a21ca9dc..75a5a70ec0b2 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   bash,
   cmake,
+  pkg-config,
   cfitsio,
   libusb1,
   kmod,
@@ -23,17 +24,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "indilib";
-  version = "2.2.0";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "indilib";
     repo = "indi";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XTb+etafMRTP/Arb087s+kZoqFT50RT1fpVDeHaGdmY=";
+    hash = "sha256-T5Ba0MwJ+jelEHkFatzvUiPB2PeZm0KMYMEdCPWgotc=";
   };
 
   nativeBuildInputs = [
     cmake
+    pkg-config
   ];
 
   nativeInstallCheckInputs = [
