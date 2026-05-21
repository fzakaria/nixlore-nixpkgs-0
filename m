From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openorbitaloptimizer: 0.2.0 -> 0.3.0
Date: Thu, 21 May 2026 17:48:55 +0000
Message-ID: <522740.patch.732700f57744@nixpkgs.nixlore.dev>
In-Reply-To: <522740@nixpkgs.nixlore.dev>
References: <522740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522740/commits/732700f57744fbf0a27e6af3fb79a1c1e314abe6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openorbitaloptimizer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openorbitaloptimizer/package.nix b/pkgs/by-name/op/openorbitaloptimizer/package.nix
index ba6b4fa91a73..e7e74680acca 100644
--- a/pkgs/by-name/op/openorbitaloptimizer/package.nix
+++ b/pkgs/by-name/op/openorbitaloptimizer/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openorbitaloptimizer";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "susilehtola";
     repo = "openorbitaloptimizer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-naZwe56c1wsng4L/Q1waPiACeEiEAMhvzr5XMwC1uoY=";
+    hash = "sha256-bX+pJXZsAdPuWjJi/BynvQt8JnWQAd8NcXTWSH7bi40=";
   };
 
   nativeBuildInputs = [
