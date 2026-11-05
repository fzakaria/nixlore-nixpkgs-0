From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat-native: 2.0.16 -> 2.0.17
Date: Thu, 05 Nov 2026 16:56:25 +0000
Message-ID: <583686.patch.76781a3e8277@nixpkgs.nixlore.dev>
In-Reply-To: <583686@nixpkgs.nixlore.dev>
References: <583686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583686/commits/76781a3e82773ee309b551acc74fcaed9c375839
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomcat-native/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tomcat-native/package.nix b/pkgs/by-name/to/tomcat-native/package.nix
index e292da8a3dfe..aefbb708e455 100644
--- a/pkgs/by-name/to/tomcat-native/package.nix
+++ b/pkgs/by-name/to/tomcat-native/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "tomcat-native";
-  version = "2.0.16";
+  version = "2.0.17";
 
   src = fetchurl {
     url = "mirror://apache/tomcat/tomcat-connectors/native/${version}/source/${pname}-${version}-src.tar.gz";
-    hash = "sha256-eF/dmaIC9EKwhbxxjS++s5O4WXmqSilDMCEYxKzWhjA=";
+    hash = "sha256-Naiu6KsszOWH3+peo8eIR/cvcz/sQYSrdSHQ06NNKaU=";
   };
 
   sourceRoot = "${pname}-${version}-src/native";
