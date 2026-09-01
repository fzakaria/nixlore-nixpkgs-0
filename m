From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongoc: 1.30.9 -> 2.6.0
Date: Tue, 01 Sep 2026 04:24:28 +0000
Message-ID: <558661.patch.57fcf70dfb96@nixpkgs.nixlore.dev>
In-Reply-To: <558661@nixpkgs.nixlore.dev>
References: <558661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558661/commits/57fcf70dfb96d4febba24971a9707fd7759eebfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mongoc/package.nix b/pkgs/by-name/mo/mongoc/package.nix
index b5f1754a4a29..16876d2e21f5 100644
--- a/pkgs/by-name/mo/mongoc/package.nix
+++ b/pkgs/by-name/mo/mongoc/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mongoc";
-  version = "1.30.9";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongo-c-driver";
     tag = finalAttrs.version;
-    hash = "sha256-5msXPEt4a/Q/LDSowf2Eu2HD7ktrTrB9Adi/PtPIs5o=";
+    hash = "sha256-FMDD4G+BJTI8Dt6WW48vMfsqgrlHg6+33HbXZur2Yr0=";
   };
 
   nativeBuildInputs = [
