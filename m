From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/38] wslay: pin to nettle_3
Date: Mon, 07 Dec 2026 22:57:59 +0000
Message-ID: <598990.patch.e030f0e1debc@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/e030f0e1debc5803e1239461590ad3aa83f15feb
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225759.T8358cttj-HEyg5LmyJT-T3jYZ1vDcOkap2Lcprw3Bc@z>

---
 pkgs/by-name/ws/wslay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ws/wslay/package.nix b/pkgs/by-name/ws/wslay/package.nix
index 229d1e335859..6d4a29c432c8 100644
--- a/pkgs/by-name/ws/wslay/package.nix
+++ b/pkgs/by-name/ws/wslay/package.nix
@@ -6,7 +6,7 @@
   cunit,
   sphinx,
   autoreconfHook,
-  nettle,
+  nettle_3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     sphinx
   ];
 
-  buildInputs = [ nettle ];
+  buildInputs = [ nettle_3 ];
 
   doCheck = true;
 
