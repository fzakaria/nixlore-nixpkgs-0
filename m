From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lombok: 1.18.42 -> 1.18.46
Date: Wed, 25 Mar 2026 12:36:00 +0000
Message-ID: <503352.patch.fb8266a908b5@nixpkgs.nixlore.dev>
In-Reply-To: <503352@nixpkgs.nixlore.dev>
References: <503352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503352/commits/fb8266a908b5d5f49c1329d3773acf46a1d156fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lombok/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/lombok/package.nix b/pkgs/by-name/lo/lombok/package.nix
index 092e63a9e5c3..32be39eb22d1 100644
--- a/pkgs/by-name/lo/lombok/package.nix
+++ b/pkgs/by-name/lo/lombok/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lombok";
-  version = "1.18.42";
+  version = "1.18.46";
 
   src = fetchurl {
     url = "https://projectlombok.org/downloads/lombok-${finalAttrs.version}.jar";
-    sha256 = "sha256-NIik6ZlMJllrqs7r7ljK02pQ472uxb5ytYNNPDtWAwY=";
+    sha256 = "sha256-AfexoBXjPiti1fXzcFMwY1erFBX9GB/Lp3lPXRmMESY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
