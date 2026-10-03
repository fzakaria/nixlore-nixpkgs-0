From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-n3iwf: 1.3.5 -> 1.3.6
Date: Sat, 03 Oct 2026 10:12:01 +0000
Message-ID: <569739.patch.f35625a06796@nixpkgs.nixlore.dev>
In-Reply-To: <569739@nixpkgs.nixlore.dev>
References: <569739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569739/commits/f35625a067965f0d36327c82668d2c1d897453ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-n3iwf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-n3iwf/package.nix b/pkgs/by-name/fr/free5gc-n3iwf/package.nix
index 8185a883cf70..594d19855783 100644
--- a/pkgs/by-name/fr/free5gc-n3iwf/package.nix
+++ b/pkgs/by-name/fr/free5gc-n3iwf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-n3iwf";
-  version = "1.3.5";
+  version = "1.3.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "n3iwf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9J7Ig/UBIz27elgcPgrIkaJcEyKpR+T3DosU30BMc80=";
+    hash = "sha256-Kl/dvC/gagkc1kWQW+/cxBRzAG+GNAINFNTrro0tfIA=";
   };
 
-  vendorHash = "sha256-Jov/K0gvi8R7vZ4sHkJ5eINM74L7nn421544WhwBxUc=";
+  vendorHash = "sha256-2u3Hhnqr0tztD11ZNLpvYzx9A5nuCqFEQ4tw9R/jcyQ=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
