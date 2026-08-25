From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jython: 2.7.4 -> 2.7.5b1
Date: Tue, 25 Aug 2026 01:04:04 +0000
Message-ID: <556270.patch.c789b166582b@nixpkgs.nixlore.dev>
In-Reply-To: <556270@nixpkgs.nixlore.dev>
References: <556270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556270/commits/c789b166582bfd3daa76c381b5b018544c3839ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jy/jython/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jy/jython/package.nix b/pkgs/by-name/jy/jython/package.nix
index b5d3ddde71bb..f3577948eced 100644
--- a/pkgs/by-name/jy/jython/package.nix
+++ b/pkgs/by-name/jy/jython/package.nix
@@ -9,11 +9,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "jython";
 
-  version = "2.7.4";
+  version = "2.7.5b1";
 
   src = fetchurl {
     url = "https://search.maven.org/remotecontent?filepath=org/python/jython-standalone/${finalAttrs.version}/jython-standalone-${finalAttrs.version}.jar";
-    sha256 = "sha256-H7oXae/8yLGfXhBDa8gnShWM6YhVnyV5J8JMc7sTfzw=";
+    sha256 = "sha256-CzrxX62Q3TqIeojuT7mvCCyzNc/xmlT1knZz4yh2EpA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
