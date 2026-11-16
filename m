From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "clevercsv: fix build error"
Date: Mon, 16 Nov 2026 22:18:04 +0000
Message-ID: <589206.patch.bd47d15afa58@nixpkgs.nixlore.dev>
In-Reply-To: <589206@nixpkgs.nixlore.dev>
References: <589206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589206/commits/bd47d15afa58b0dcfbccbba66088c0978f4fbbca
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1329745f8927dc0be872c25cf82a562780eda359.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/clevercsv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clevercsv/default.nix b/pkgs/development/python-modules/clevercsv/default.nix
index 0a77a9e04a11..4fe573c00257 100644
--- a/pkgs/development/python-modules/clevercsv/default.nix
+++ b/pkgs/development/python-modules/clevercsv/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 
   # dependencies
-  chardet_5,
+  chardet,
   regex,
   packaging,
 
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    chardet_5
+    chardet
     regex
     packaging
   ];
