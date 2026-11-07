From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conduit: 0.9.9 -> 0.9.10
Date: Sat, 07 Nov 2026 02:19:32 +0000
Message-ID: <584241.patch.f953f1d2d061@nixpkgs.nixlore.dev>
In-Reply-To: <584241@nixpkgs.nixlore.dev>
References: <584241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584241/commits/f953f1d2d061d23e5a6399f95d3a5d1b38a14d37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conduit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/conduit/package.nix b/pkgs/by-name/co/conduit/package.nix
index 7f36ac55f470..527a438dbc59 100644
--- a/pkgs/by-name/co/conduit/package.nix
+++ b/pkgs/by-name/co/conduit/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "conduit";
-  version = "0.9.9";
+  version = "0.9.10";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "conduit";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-l3fBK20AqNmdOfFtZ+wburekv/+A1VGSQM+V47h/DBI=";
+    hash = "sha256-2qzrkbYatHM47zu6834y2c/dL5E7K9h1EO1cs+Qx3bQ=";
   };
 
   nativeBuildInputs = [
