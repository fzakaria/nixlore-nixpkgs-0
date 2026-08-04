From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven_4: 4.0.0-rc-5 -> 4.0.0-rc-6
Date: Tue, 04 Aug 2026 13:07:50 +0000
Message-ID: <549135.patch.745eae99e277@nixpkgs.nixlore.dev>
In-Reply-To: <549135@nixpkgs.nixlore.dev>
References: <549135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549135/commits/745eae99e277acbfa0ae836ea19763d09ea21661
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maven_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maven_4/package.nix b/pkgs/by-name/ma/maven_4/package.nix
index 9a9b151302f7..47ebbce73d4d 100644
--- a/pkgs/by-name/ma/maven_4/package.nix
+++ b/pkgs/by-name/ma/maven_4/package.nix
@@ -13,11 +13,11 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "maven";
-  version = "4.0.0-rc-5";
+  version = "4.0.0-rc-6";
 
   src = fetchurl {
     url = "mirror://apache/maven/maven-4/${finalAttrs.version}/binaries/apache-maven-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-7OalyZ09BBx25/7RgU656jogoSC8s8I1pz0sTo2xbKE=";
+    hash = "sha256-/B0VCwGZnwlmKbuvSOiuQ00ATV3DbDOWK8i+ZXnT+R0=";
   };
 
   sourceRoot = ".";
