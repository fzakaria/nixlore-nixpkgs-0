From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uncrustify: 0.82.0 -> 0.83.0
Date: Sun, 17 May 2026 09:07:33 +0000
Message-ID: <521199.patch.3f83e0b6c94b@nixpkgs.nixlore.dev>
In-Reply-To: <521199@nixpkgs.nixlore.dev>
References: <521199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521199/commits/3f83e0b6c94b348812589d3b694b43175bcbf2d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uncrustify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/uncrustify/package.nix b/pkgs/by-name/un/uncrustify/package.nix
index 3a6fcadf0581..05a475933d39 100644
--- a/pkgs/by-name/un/uncrustify/package.nix
+++ b/pkgs/by-name/un/uncrustify/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uncrustify";
-  version = "0.82.0";
+  version = "0.83.0";
 
   src = fetchFromGitHub {
     owner = "uncrustify";
     repo = "uncrustify";
     rev = "uncrustify-${finalAttrs.version}";
-    sha256 = "sha256-sBIjBN3tP/gwTWHDLwonEIfk3OduqQtixn4sn28V7pI=";
+    sha256 = "sha256-EcT9A9rQCfSqJqqhfdSIZP/29W+I+PHbfvqQ4Bsq5mE=";
   };
 
   nativeBuildInputs = [
