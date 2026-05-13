From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sccmhunter: 2.0.0 -> .1.1.11
Date: Wed, 13 May 2026 08:47:38 +0000
Message-ID: <519701.patch.34f6a928aebc@nixpkgs.nixlore.dev>
In-Reply-To: <519701@nixpkgs.nixlore.dev>
References: <519701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519701/commits/34f6a928aebc858ef0b4e5e2253adc5b017f5c56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccmhunter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
index fca62c6e2832..8d6b30fb45a7 100644
--- a/pkgs/by-name/sc/sccmhunter/package.nix
+++ b/pkgs/by-name/sc/sccmhunter/package.nix
@@ -7,14 +7,14 @@
 }:
 python312Packages.buildPythonApplication (finalAttrs: {
   pname = "sccmhunter";
-  version = "2.0.0";
+  version = ".1.1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "garrettfoster13";
     repo = "sccmhunter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aWZx5KfsuhyT08OmYFHKVO8Sr9g5WHXpKLpijo2TAPI=";
+    hash = "sha256-uM5TkKFfkgIz70Bs55UbNaTVuElqZmHgb9nudGhLCGg=";
   };
 
   build-system = with python312Packages; [
