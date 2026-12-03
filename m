From: "nemonical" <admin@nemonical.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hyphanet: update fetchFromGithub hash to newest version
Date: Thu, 03 Dec 2026 23:10:14 +0000
Message-ID: <597251.patch.5ba2b9ae4328@nixpkgs.nixlore.dev>
In-Reply-To: <597251@nixpkgs.nixlore.dev>
References: <597251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597251/commits/5ba2b9ae4328b6773a0a4b4221045d450fe8c70c
X-GitHub-Login: nemonical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyphanet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyphanet/package.nix b/pkgs/by-name/hy/hyphanet/package.nix
index 6c281ee8bc9c..d01ab773f70c 100644
--- a/pkgs/by-name/hy/hyphanet/package.nix
+++ b/pkgs/by-name/hy/hyphanet/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "hyphanet";
     repo = "fred";
     tag = "build0${version}";
-    hash = "sha256-MmI/e/Sh4WeSSw2//xpmJtF5/oC9+eauXnTMLuojb2A=";
+    hash = "sha256-05yx3RDdjUIyX6fD0iX1i1XLCxBmkpn0Ilj/INOXhU0=";
   };
 
   nativeBuildInputs = [
