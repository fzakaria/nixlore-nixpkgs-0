From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lombok: 1.18.46 -> 1.18.48
Date: Thu, 03 Sep 2026 01:10:06 +0000
Message-ID: <559340.patch.6fc2d0cf7df9@nixpkgs.nixlore.dev>
In-Reply-To: <559340@nixpkgs.nixlore.dev>
References: <559340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559340/commits/6fc2d0cf7df9de1fda4cff0ca810763e6883cab5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lombok/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/lombok/package.nix b/pkgs/by-name/lo/lombok/package.nix
index 32be39eb22d1..d802b9cd5129 100644
--- a/pkgs/by-name/lo/lombok/package.nix
+++ b/pkgs/by-name/lo/lombok/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lombok";
-  version = "1.18.46";
+  version = "1.18.48";
 
   src = fetchurl {
     url = "https://projectlombok.org/downloads/lombok-${finalAttrs.version}.jar";
-    sha256 = "sha256-AfexoBXjPiti1fXzcFMwY1erFBX9GB/Lp3lPXRmMESY=";
+    sha256 = "sha256-hUd6RlXrssB0qQmc+3Sb5FREn+5WTUKCYQ3xuF98UIs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
