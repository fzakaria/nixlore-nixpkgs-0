From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diylc: 6.11.0 -> 6.12.0
Date: Mon, 07 Dec 2026 09:12:40 +0000
Message-ID: <598667.patch.07e8e0a0cd07@nixpkgs.nixlore.dev>
In-Reply-To: <598667@nixpkgs.nixlore.dev>
References: <598667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598667/commits/07e8e0a0cd07276d16df553d61b66c88840e0fee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diylc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diylc/package.nix b/pkgs/by-name/di/diylc/package.nix
index b7beb1fc9433..6bd5f1caecd0 100644
--- a/pkgs/by-name/di/diylc/package.nix
+++ b/pkgs/by-name/di/diylc/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "diylc";
-  version = "6.11.0";
+  version = "6.12.0";
 
   src = fetchurl {
     url = "https://github.com/bancika/diy-layout-creator/releases/download/v${finalAttrs.version}/diylc-${finalAttrs.version}-universal.zip";
-    hash = "sha256-zlQ1MOz++hybI0i7H0yZ/GhSNZQRut9+w22QNqsrTs0=";
+    hash = "sha256-n4JR9jbUcZu7Fx4xFXZsha8Y47qtJvwOnUIXnEeP01Y=";
   };
 
   nativeBuildInputs = [
