From: "Johannes Kleine" <linux@cj-k.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminer: 6.3.1 -> 6.3.2
Date: Wed, 09 Dec 2026 21:37:50 +0000
Message-ID: <600033.patch.1f39935486fc@nixpkgs.nixlore.dev>
In-Reply-To: <600033@nixpkgs.nixlore.dev>
References: <600033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600033/commits/1f39935486fc4d65d987ddeefbd0a34f490ab9b1
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adminer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
index ce20bc1b8221..435c4d5e9c91 100644
--- a/pkgs/by-name/ad/adminer/package.nix
+++ b/pkgs/by-name/ad/adminer/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "adminer";
-  version = "6.3.1";
+  version = "6.3.2";
 
   # not using fetchFromGitHub as the git repo relies on submodules that are included in the tar file
   src = fetchurl {
     url = "https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip";
-    hash = "sha256-QR/oifyH5JOmyZrs0O0OWkgr1yt87GFLQLZqBlz2OWo=";
+    hash = "sha256-OcCXk+kVztHOKW6GQGiYcvRcT6PYizT681GuSDdmNZI=";
   };
 
   nativeBuildInputs = [
