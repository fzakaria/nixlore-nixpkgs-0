From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/93] decode-spam-headers: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:15 +0000
Message-ID: <516961.patch.4a7a904a855c@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/4a7a904a855caa9fdc5e8d1b7fdc94c20d99857d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decode-spam-headers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/decode-spam-headers/package.nix b/pkgs/by-name/de/decode-spam-headers/package.nix
index 4baec38c5c56..bac2d37217f5 100644
--- a/pkgs/by-name/de/decode-spam-headers/package.nix
+++ b/pkgs/by-name/de/decode-spam-headers/package.nix
@@ -5,7 +5,7 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "decode-spam-headers";
   version = "2022-09-22-unreleased";
 
@@ -26,11 +26,11 @@ python3Packages.buildPythonApplication rec {
   installPhase = ''
     install -D decode-spam-headers.py $out/bin/decode-spam-headers
 
-    mkdir -p $doc/share/doc/${pname}
+    mkdir -p $doc/share/doc/decode-spam-headers
     mv \
       README.md \
       img/ \
-      $doc/share/doc/${pname}
+      $doc/share/doc/decode-spam-headers
   '';
 
   propagatedBuildInputs = [
