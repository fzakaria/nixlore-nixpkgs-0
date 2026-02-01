From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gpclient: use makeBinaryWrapper
Date: Sun, 01 Feb 2026 00:45:02 +0000
Message-ID: <485779.patch.44915d8213ba@nixpkgs.nixlore.dev>
In-Reply-To: <485779@nixpkgs.nixlore.dev>
References: <485779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485779/commits/44915d8213bad6b1b015643419ae1abdea52a794
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 17aa124679e1..8d9324b538e0 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -4,7 +4,7 @@
   glib-networking,
   stdenv,
   gpauth,
-  makeWrapper,
+  makeBinaryWrapper,
   autoconf,
   automake,
   libtool,
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [
     perl
-    makeWrapper
+    makeBinaryWrapper
     pkg-config
 
     # used to build vendored openconnect
