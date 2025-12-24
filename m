From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdaliclock: 2.48 -> 2.49
Date: Wed, 24 Dec 2025 00:35:44 +0000
Message-ID: <473720.patch.41213140998e@nixpkgs.nixlore.dev>
In-Reply-To: <473720@nixpkgs.nixlore.dev>
References: <473720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473720/commits/41213140998ecce2d13230a0fd0a124c7e2b6a68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdaliclock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdaliclock/package.nix b/pkgs/by-name/xd/xdaliclock/package.nix
index 238dce13bd8d..f7fbc9367f08 100644
--- a/pkgs/by-name/xd/xdaliclock/package.nix
+++ b/pkgs/by-name/xd/xdaliclock/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xdaliclock";
-  version = "2.48";
+  version = "2.49";
 
   src = fetchurl {
     url = "https://www.jwz.org/xdaliclock/xdaliclock-${version}.tar.gz";
-    hash = "sha256-BZiqjTSSAgvT/56OJDcKh4pDP9uqVhR5cCx89H+5FLQ=";
+    hash = "sha256-jRTlt8IYZZ6EDLyU7kLQ2bktQztnj15IUpqUBvntXU8=";
   };
 
   # Note: don't change this to set sourceRoot, or updateAutotoolsGnuConfigScriptsHook
