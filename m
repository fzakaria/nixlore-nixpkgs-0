From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tevent: 0.17.1 -> 0.17.2
Date: Thu, 05 Nov 2026 01:38:59 +0000
Message-ID: <583420.patch.6abbaa79e24d@nixpkgs.nixlore.dev>
In-Reply-To: <583420@nixpkgs.nixlore.dev>
References: <583420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583420/commits/6abbaa79e24dc78d8ed1cf03f5914166f6344cc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a16af55820430458d87591c4e176de52abb8962e)
---
 pkgs/by-name/te/tevent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tevent/package.nix b/pkgs/by-name/te/tevent/package.nix
index 0a72e5133d26..b0a064d39480 100644
--- a/pkgs/by-name/te/tevent/package.nix
+++ b/pkgs/by-name/te/tevent/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tevent";
-  version = "0.17.1";
+  version = "0.17.2";
 
   src = fetchurl {
     url = "mirror://samba/tevent/tevent-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-G+LepzfN4l/gZiH4SUXmPrcSWeDEPp+PXaSC2rGnvpI=";
+    sha256 = "sha256-5TsawojQF9Zt3gRxzUKagGFo7PBxedfwGVcten4F8NY=";
   };
 
   nativeBuildInputs = [
