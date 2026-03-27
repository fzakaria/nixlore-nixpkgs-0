From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python3Packages.liblistenbrainz: 0.6.1 -> 0.7.0
Date: Fri, 27 Mar 2026 03:07:57 +0000
Message-ID: <503933.patch.8ad78004ec0a@nixpkgs.nixlore.dev>
In-Reply-To: <503933@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933/commits/8ad78004ec0a1cdb2550b82b8a801c9b62fffcb2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/metabrainz/liblistenbrainz/compare/v0.6.1...0.7.0

Changelog: https://github.com/metabrainz/liblistenbrainz/releases/tag/0.7.0
---
 pkgs/development/python-modules/liblistenbrainz/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/liblistenbrainz/default.nix b/pkgs/development/python-modules/liblistenbrainz/default.nix
index 867fc84fa7d5..4a067f9a4849 100644
--- a/pkgs/development/python-modules/liblistenbrainz/default.nix
+++ b/pkgs/development/python-modules/liblistenbrainz/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "liblistenbrainz";
-  version = "0.6.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metabrainz";
     repo = "liblistenbrainz";
-    tag = "v${version}";
-    hash = "sha256-2/EUzkC+8u6SQZYstIqJnlWcz74f5UpuXh/r4ImNd0g=";
+    tag = version;
+    hash = "sha256-fZgIVGDUJ4Dh/7CIOugvpRP7FoijpsgA3bBKJMmDd7o=";
   };
 
   build-system = [
