From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynamips: 0.2.25 -> 0.2.26
Date: Tue, 01 Dec 2026 16:35:20 +0000
Message-ID: <596171.patch.88a90335d0db@nixpkgs.nixlore.dev>
In-Reply-To: <596171@nixpkgs.nixlore.dev>
References: <596171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596171/commits/88a90335d0db41f19ae8ef587c7e8d2a9d9885ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynamips/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dy/dynamips/package.nix b/pkgs/by-name/dy/dynamips/package.nix
index da8f6ed5137a..03d50262497a 100644
--- a/pkgs/by-name/dy/dynamips/package.nix
+++ b/pkgs/by-name/dy/dynamips/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dynamips";
-  version = "0.2.25";
+  version = "0.2.26";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GNS3";
     repo = "dynamips";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ms7MtMeGbfPIzhfSgSj7KkTaFhr+fuLz1cOKFHrjchQ=";
+    hash = "sha256-qLoHfliO6ejCM1icdIpN9md9VV5B3ndrMWdNybDH5D4=";
   };
 
   nativeBuildInputs = [
