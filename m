From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapui: 5.10.0 -> 5.10.1
Date: Sat, 21 Nov 2026 01:25:21 +0000
Message-ID: <591119.patch.0ba494f42ce3@nixpkgs.nixlore.dev>
In-Reply-To: <591119@nixpkgs.nixlore.dev>
References: <591119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591119/commits/0ba494f42ce39934caf6c692c6e10f1a1daf6efb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soapui/package.nix b/pkgs/by-name/so/soapui/package.nix
index b84c13c19f97..21ace4e88e39 100644
--- a/pkgs/by-name/so/soapui/package.nix
+++ b/pkgs/by-name/so/soapui/package.nix
@@ -17,11 +17,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapui";
-  version = "5.10.0";
+  version = "5.10.1";
 
   src = fetchurl {
     url = "https://dl.eviware.com/soapuios/${finalAttrs.version}/SoapUI-${finalAttrs.version}-linux-bin.tar.gz";
-    sha256 = "sha256-5zwE/snEYApm23wjTnTWfgiEM0ymSNHPcIzKoY6ZK3c=";
+    sha256 = "sha256-szaBEI5M0S/kHusB6e/xnUnrRqHcI7DYnNM/ZlyncHU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
