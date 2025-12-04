From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sums: 0.15 -> 0.16
Date: Thu, 04 Dec 2025 16:07:09 +0000
Message-ID: <467863.patch.e7744952a536@nixpkgs.nixlore.dev>
In-Reply-To: <467863@nixpkgs.nixlore.dev>
References: <467863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467863/commits/e7744952a53687b811dd18251d8c2ddeabad86bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8af33db95a9476e0408c3f28a8511f46ddee88a)
---
 pkgs/by-name/su/sums/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sums/package.nix b/pkgs/by-name/su/sums/package.nix
index 27a59480c0aa..93e4761f049a 100644
--- a/pkgs/by-name/su/sums/package.nix
+++ b/pkgs/by-name/su/sums/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sums";
-  version = "0.15";
+  version = "0.16";
 
   src = fetchFromGitLab {
     owner = "leesonwai";
     repo = "sums";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-L+ND18cqXAi0qqt1lECQlx2cBX9HrhAXNFxHFl9wjU8=";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-X+AMUH8nJli0Um1bH0gDGLnfHGknqea3DZxH+tdTEr8=";
   };
 
   nativeBuildInputs = [
