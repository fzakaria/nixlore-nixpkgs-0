From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivliostyle: 11.5.0 -> 11.6.0
Date: Wed, 25 Nov 2026 21:26:05 +0000
Message-ID: <593295.patch.b8b80ad408fc@nixpkgs.nixlore.dev>
In-Reply-To: <593295@nixpkgs.nixlore.dev>
References: <593295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593295/commits/b8b80ad408fc15790894c569e39135e4a7cc767e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e10e8e327bf11467c39077ec3c92d9f96cac761)
---
 pkgs/by-name/vi/vivliostyle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vivliostyle/package.nix b/pkgs/by-name/vi/vivliostyle/package.nix
index 8f286815f66e..efac6e60d964 100644
--- a/pkgs/by-name/vi/vivliostyle/package.nix
+++ b/pkgs/by-name/vi/vivliostyle/package.nix
@@ -24,13 +24,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vivliostyle";
-  version = "11.5.0";
+  version = "11.6.0";
 
   src = fetchFromGitHub {
     owner = "vivliostyle";
     repo = "vivliostyle-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mruulx2Zz98Xgqs452DeNu+OADTmyyedYt82bzilyg4=";
+    hash = "sha256-zaQmDi10E742pNwHty1jKtDMVevOr7eHY8dcgmzAS2s=";
   };
 
   patches = [
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-AK1Q6Q7OyRDWO87WhIQepMAJaCVihocnAPIpF4x+waw=";
+    hash = "sha256-Um+bfz4n/ocizH2GAXtmXPcj6vNR7fUzS0cU3AgwXmA=";
   };
 
   nativeBuildInputs = [
