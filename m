From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridcoin-research: 5.5.2.0 -> 5.5.3.0
Date: Sat, 21 Nov 2026 01:27:16 +0000
Message-ID: <591120.patch.a70baa0a8c84@nixpkgs.nixlore.dev>
In-Reply-To: <591120@nixpkgs.nixlore.dev>
References: <591120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591120/commits/a70baa0a8c8406f94314ec06d12d1ad65acd4abc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridcoin-research/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/gridcoin-research/package.nix b/pkgs/by-name/gr/gridcoin-research/package.nix
index 1b05097e683d..d6b70f4b5b47 100644
--- a/pkgs/by-name/gr/gridcoin-research/package.nix
+++ b/pkgs/by-name/gr/gridcoin-research/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = if withGui then "gridcoin-research" else "gridcoin-researchd";
-  version = "5.5.2.0";
+  version = "5.5.3.0";
 
   src = fetchFromGitHub {
     owner = "gridcoin-community";
     repo = "Gridcoin-Research";
     tag = "${finalAttrs.version}";
-    hash = "sha256-soqzhKI04/zaAWPzn8eRx1wEW5sh3PIfO6jv+/cdfYs=";
+    hash = "sha256-uRt2WR7Dxhqu1c2i/zfN+AAPUZA61Ny6z5T8N8MPnv4=";
   };
 
   strictDeps = true;
