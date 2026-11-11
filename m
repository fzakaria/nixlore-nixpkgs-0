From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libepubgen: 0.1.1 -> 0.1.2
Date: Wed, 11 Nov 2026 04:24:29 +0000
Message-ID: <586550.patch.4e4c5fbfa185@nixpkgs.nixlore.dev>
In-Reply-To: <586550@nixpkgs.nixlore.dev>
References: <586550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586550/commits/4e4c5fbfa18589283e3327abe614f9b88f24bdc3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libepubgen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libepubgen/package.nix b/pkgs/by-name/li/libepubgen/package.nix
index 3deb919a43ba..6ae34f87a97f 100644
--- a/pkgs/by-name/li/libepubgen/package.nix
+++ b/pkgs/by-name/li/libepubgen/package.nix
@@ -12,12 +12,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libepubgen";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchgit {
     url = "https://git.code.sf.net/p/libepubgen/code";
     rev = "libepubgen-${finalAttrs.version}";
-    hash = "sha256-wPpU8Sfhx9GIgDmT/otT5yV4iQKm9QPZqgSBTfFcbbg=";
+    hash = "sha256-EzhUkxqW2rXX01l0B64Lyw/+qSWgEIUvHn430gKhpZM=";
   };
 
   nativeBuildInputs = [
