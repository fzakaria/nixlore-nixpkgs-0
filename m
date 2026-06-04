From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapui: 5.9.1 -> 5.10.0
Date: Thu, 04 Jun 2026 00:46:55 +0000
Message-ID: <527804.patch.a719139336dc@nixpkgs.nixlore.dev>
In-Reply-To: <527804@nixpkgs.nixlore.dev>
References: <527804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527804/commits/a719139336dc2ee5b5bb7d178a2a34be3b779052
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soapui/package.nix b/pkgs/by-name/so/soapui/package.nix
index 8bd17651b58a..eb7f5157db6f 100644
--- a/pkgs/by-name/so/soapui/package.nix
+++ b/pkgs/by-name/so/soapui/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapui";
-  version = "5.9.1";
+  version = "5.10.0";
 
   src = fetchurl {
     url = "https://dl.eviware.com/soapuios/${finalAttrs.version}/SoapUI-${finalAttrs.version}-linux-bin.tar.gz";
-    sha256 = "sha256-VlI6TcesavKOpKf/R8S6IubepkthArFf8Jmi7YUGHjs=";
+    sha256 = "sha256-5zwE/snEYApm23wjTnTWfgiEM0ymSNHPcIzKoY6ZK3c=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
