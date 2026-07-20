From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faac: 1.50 -> 2.2
Date: Mon, 20 Jul 2026 07:35:49 +0000
Message-ID: <543742.patch.30fb01154ebe@nixpkgs.nixlore.dev>
In-Reply-To: <543742@nixpkgs.nixlore.dev>
References: <543742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543742/commits/30fb01154ebe42fad0479e0dfec1df8fd4ab996c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faac/package.nix b/pkgs/by-name/fa/faac/package.nix
index 8c7acfd4a127..2314a02dcbfc 100644
--- a/pkgs/by-name/fa/faac/package.nix
+++ b/pkgs/by-name/fa/faac/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "faac";
-  version = "1.50";
+  version = "2.2";
 
   src = fetchFromGitHub {
     owner = "knik0";
     repo = "faac";
     tag = "faac-${finalAttrs.version}";
-    hash = "sha256-264+OHyqG5Ccwx15cHhDqsk+9Z6UsdYr0bvrPWHP5xw=";
+    hash = "sha256-K3cQSSIj4MJIezb4PjeDzQGMHztEunLPlNcI3S+Fkr8=";
   };
 
   nativeBuildInputs = [
