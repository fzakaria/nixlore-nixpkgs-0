From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrrtest: 2.1.0 -> 2.1.1
Date: Mon, 15 Jun 2026 00:32:34 +0000
Message-ID: <531825.patch.f9febb7d44e2@nixpkgs.nixlore.dev>
In-Reply-To: <531825@nixpkgs.nixlore.dev>
References: <531825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531825/commits/f9febb7d44e221a93dcf63d5c7dbaf5bb838bdd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrrtest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vr/vrrtest/package.nix b/pkgs/by-name/vr/vrrtest/package.nix
index 8f2fa61f44a6..1396b85056a6 100644
--- a/pkgs/by-name/vr/vrrtest/package.nix
+++ b/pkgs/by-name/vr/vrrtest/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vrrtest";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "Nixola";
     repo = "VRRTest";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-esyD+BpdnB8miUrIjV6P8Lho1xztmhLDnKxdQKW8GXc=";
+    hash = "sha256-xosnYd55fUas3p90oWUCT5p5Y37iX2nTxkcgejYWmLE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
