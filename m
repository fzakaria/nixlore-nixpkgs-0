From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pig: 0.17.0 -> 0.18.0
Date: Tue, 28 Apr 2026 12:41:57 +0000
Message-ID: <514408.patch.da6428688a88@nixpkgs.nixlore.dev>
In-Reply-To: <514408@nixpkgs.nixlore.dev>
References: <514408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514408/commits/da6428688a8876444b3ecf6359e20e824a4f612b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pig/package.nix b/pkgs/by-name/pi/pig/package.nix
index f1b78c038534..3a07d80b53d7 100644
--- a/pkgs/by-name/pi/pig/package.nix
+++ b/pkgs/by-name/pi/pig/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pig";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchurl {
     url = "mirror://apache/pig/pig-${finalAttrs.version}/pig-${finalAttrs.version}.tar.gz";
-    sha256 = "1wwpg0w47f49rnivn2d26vrxgyfl9gpqx3vmzbl5lhx6x5l3fqbd";
+    sha256 = "sha256-aEWtuTajw7zHFFF2WVPK5BA+QQui9sWkfMm+yt4KQ0o=";
 
   };
 
