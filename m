From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tocpdf: 0.3.9 -> .0.3.9
Date: Tue, 12 May 2026 20:49:31 +0000
Message-ID: <519541.patch.d0f03827501e@nixpkgs.nixlore.dev>
In-Reply-To: <519541@nixpkgs.nixlore.dev>
References: <519541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519541/commits/d0f03827501ecc0b94811ae79917df50c08afc31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tocpdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tocpdf/package.nix b/pkgs/by-name/to/tocpdf/package.nix
index 84728a31bb79..559063177e22 100644
--- a/pkgs/by-name/to/tocpdf/package.nix
+++ b/pkgs/by-name/to/tocpdf/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tocpdf";
-  version = "0.3.9";
+  version = ".0.3.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kszenes";
     repo = "tocPDF";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RaNMhEgJ2pSL9BvK1d2Z8AsUPhARaRtEiCnt/2E2uNs=";
+    hash = "sha256-XcmULtGKXO+G+9BaQBxrHXNDpL7TnUJ0ar+bygtWK48=";
   };
 
   build-system = with python3Packages; [
