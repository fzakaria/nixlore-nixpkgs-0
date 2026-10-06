From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bigloo: 4.7a -> 4.7b
Date: Tue, 06 Oct 2026 18:03:27 +0000
Message-ID: <570959.patch.117cbafc5f04@nixpkgs.nixlore.dev>
In-Reply-To: <570959@nixpkgs.nixlore.dev>
References: <570959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570959/commits/117cbafc5f047e971b59e45cf212fbb26e0e75d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bigloo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bigloo/package.nix b/pkgs/by-name/bi/bigloo/package.nix
index b1b40e8d0bfb..fa157d4ee656 100644
--- a/pkgs/by-name/bi/bigloo/package.nix
+++ b/pkgs/by-name/bi/bigloo/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bigloo";
-  version = "4.7a";
+  version = "4.7b";
 
   src = fetchurl {
     url = "https://www-sop.inria.fr/mimosa/fp/Bigloo/download/bigloo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-RCXDf0meLfGnvjM0roUg/XYhRzPZ2f6XsvunHRxM9js=";
+    hash = "sha256-Biccw9pcFk1/tKXcKcRC8T1PS0gxnmPED4v6Etw58iw=";
   };
 
   nativeBuildInputs = [
