From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memos: 0.29.0 -> 0.29.1
Date: Fri, 05 Jun 2026 13:58:42 +0000
Message-ID: <528437.patch.e0e05cf29b66@nixpkgs.nixlore.dev>
In-Reply-To: <528437@nixpkgs.nixlore.dev>
References: <528437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528437/commits/e0e05cf29b66e2d1042760f5714c480982743082
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/usememos/memos/releases/tag/v0.29.1
---
 pkgs/by-name/me/memos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
index 6ad36eb53454..ba786d2f0ec6 100644
--- a/pkgs/by-name/me/memos/package.nix
+++ b/pkgs/by-name/me/memos/package.nix
@@ -14,12 +14,12 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "memos";
-  version = "0.29.0";
+  version = "0.29.1";
   src = fetchFromGitHub {
     owner = "usememos";
     repo = "memos";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-l9jyByfVCx+z41H+RVgkggjkVSoleHq+mR6nhgk9Pj8=";
+    hash = "sha256-bc9NWP/CauR3gKBOPFg8urD9dSUq0jtfwQOknkPbX0s=";
   };
 
   memos-web = stdenvNoCC.mkDerivation (finalWebAttrs: {
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
       inherit pnpm;
       sourceRoot = "${finalWebAttrs.src.name}/web";
       fetcherVersion = 3;
-      hash = "sha256-Ki9rC1i0gvz+4La0GZIF40mZPwv/EwzhHUaealSpU40=";
+      hash = "sha256-wj8Rh1/wYDKIrJQgdoJBtoP2xeQnrUBORE2Gegxwim0=";
     };
     pnpmRoot = "web";
     nativeBuildInputs = [
