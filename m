From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqb: 2.0.9 -> 2.0.10
Date: Wed, 03 Jun 2026 14:47:57 +0000
Message-ID: <527595.patch.d25c76920d02@nixpkgs.nixlore.dev>
In-Reply-To: <527595@nixpkgs.nixlore.dev>
References: <527595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527595/commits/d25c76920d02cf3c966b41316399d05d6c378c95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libqb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libqb/package.nix b/pkgs/by-name/li/libqb/package.nix
index 51b18f0ef9c9..55ae38254ba1 100644
--- a/pkgs/by-name/li/libqb/package.nix
+++ b/pkgs/by-name/li/libqb/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libqb";
-  version = "2.0.9";
+  version = "2.0.10";
 
   src = fetchFromGitHub {
     owner = "ClusterLabs";
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "AC_INIT([libqb]," "AC_INIT([libqb], ${finalAttrs.version},"
       sed -i '/m4_esyscmd(\[build-aux\/git-version-gen/ , /\]),/ d' $out/configure.ac
     '';
-    hash = "sha256-LhB7Q78heCmcgtcHqL+uEv0O2s4mXyfdTzmoCVqC0x0=";
+    hash = "sha256-raKu1JgaHvi2MHzSkS41UxwOV85RP4sgqBS9WtmX6iI=";
   };
 
   nativeBuildInputs = [
