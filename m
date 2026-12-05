From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpdf: 12.4.2 -> 12.4.3
Date: Sat, 05 Dec 2026 20:30:11 +0000
Message-ID: <598094.patch.63e428659be5@nixpkgs.nixlore.dev>
In-Reply-To: <598094@nixpkgs.nixlore.dev>
References: <598094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598094/commits/63e428659be5bfeb305d7839206594ca78f0d7bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qp/qpdf/package.nix b/pkgs/by-name/qp/qpdf/package.nix
index b3877e9943c3..456dd7f076f7 100644
--- a/pkgs/by-name/qp/qpdf/package.nix
+++ b/pkgs/by-name/qp/qpdf/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qpdf";
-  version = "12.4.2";
+  version = "12.4.3";
 
   src = fetchFromGitHub {
     owner = "qpdf";
     repo = "qpdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-57zplmLTWz+SRgIrE/rowQF+QppPyCYRTvLsXimpdWc=";
+    hash = "sha256-tbuJFs6vcWAK7bT4j0t5jlPf/sylWgC/WLRJHaIpKjs=";
   };
 
   outputs = [
