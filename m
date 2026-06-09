From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitmq-c: 0.15.0 -> 0.18.1
Date: Tue, 09 Jun 2026 03:37:12 +0000
Message-ID: <529757.patch.73df11eb7ab7@nixpkgs.nixlore.dev>
In-Reply-To: <529757@nixpkgs.nixlore.dev>
References: <529757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529757/commits/73df11eb7ab7bf700bdd82d19c1a65d1cb19af90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbitmq-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rabbitmq-c/package.nix b/pkgs/by-name/ra/rabbitmq-c/package.nix
index 3d82563c6ae2..4a7d4cdb6580 100644
--- a/pkgs/by-name/ra/rabbitmq-c/package.nix
+++ b/pkgs/by-name/ra/rabbitmq-c/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rabbitmq-c";
-  version = "0.15.0";
+  version = "0.18.1";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "alanxz";
     repo = "rabbitmq-c";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uOI+YV9aV/LGlSxr75sSii5jQ005smCVe14QAGNpKY8=";
+    hash = "sha256-C0urh28g7RpAkjP5u9kRpCFR7iVozv9TydewyXTR+Y4=";
   };
 
   nativeBuildInputs = [ cmake ];
