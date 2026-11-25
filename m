From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pjsip: 2.17 -> 2.18
Date: Wed, 25 Nov 2026 05:37:42 +0000
Message-ID: <592834.patch.95a6fb0dac68@nixpkgs.nixlore.dev>
In-Reply-To: <592834@nixpkgs.nixlore.dev>
References: <592834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592834/commits/95a6fb0dac68db8fc1d9286c0a1b19c7a7168d53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pj/pjsip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pj/pjsip/package.nix b/pkgs/by-name/pj/pjsip/package.nix
index cfb60fda6b90..7c2d95f05e4e 100644
--- a/pkgs/by-name/pj/pjsip/package.nix
+++ b/pkgs/by-name/pj/pjsip/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "pjsip";
-  version = "2.17";
+  version = "2.18";
 
   src = fetchFromGitHub {
     owner = "pjsip";
     repo = "pjproject";
     tag = finalAttrs.version;
-    hash = "sha256-n7J7+l+DVNSHZdmoBTYN6Lx++3CXwtUwvgzPiR2+Teg=";
+    hash = "sha256-0xTyGo6Ce2zphBedTPIKCPb5dDfzIVuWSrDPTOtQvds=";
   };
 
   postPatch = ''
