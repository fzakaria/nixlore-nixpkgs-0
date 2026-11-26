From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwps: 0.4.14 -> 0.4.15
Date: Thu, 26 Nov 2026 03:37:41 +0000
Message-ID: <593416.patch.f70442d53299@nixpkgs.nixlore.dev>
In-Reply-To: <593416@nixpkgs.nixlore.dev>
References: <593416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593416/commits/f70442d53299ae66e7672a189cd0d316736182ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libwps/package.nix b/pkgs/by-name/li/libwps/package.nix
index aef5555628e1..6d888b8fefa1 100644
--- a/pkgs/by-name/li/libwps/package.nix
+++ b/pkgs/by-name/li/libwps/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libwps";
-  version = "0.4.14";
+  version = "0.4.15";
 
   src = fetchurl {
     url = "mirror://sourceforge/libwps/libwps-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-xVEdlAngO446F50EZcHMKW7aBvyDcTVu9Egs2oaIadE=";
+    sha256 = "sha256-zkgZeQ/eGwsJhQCDofwwP23Gjs0r3nXHSj+ouosNb/I=";
   };
 
   nativeBuildInputs = [ pkg-config ];
