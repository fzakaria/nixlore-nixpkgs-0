From: "Laurent Le Houerou" <laurent@lehouerou.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waves: 0.1.42 -> 0.1.43
Date: Tue, 24 Mar 2026 18:40:07 +0000
Message-ID: <503117.patch.e56e919aa2d2@nixpkgs.nixlore.dev>
In-Reply-To: <503117@nixpkgs.nixlore.dev>
References: <503117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503117/commits/e56e919aa2d26e63b025e9815f55bdbb9e5f9e2d
X-GitHub-Login: llehouerou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waves/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waves/package.nix b/pkgs/by-name/wa/waves/package.nix
index 2c2c5f308636..9166c31b7fa1 100644
--- a/pkgs/by-name/wa/waves/package.nix
+++ b/pkgs/by-name/wa/waves/package.nix
@@ -10,13 +10,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "waves";
-  version = "0.1.42";
+  version = "0.1.43";
 
   src = fetchFromGitHub {
     owner = "llehouerou";
     repo = "waves";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UReEoPXVGwBpWs53Dk8iWn2el2+/9PMAJ5KW4M9FjnA=";
+    hash = "sha256-mHA96EijTTUY2yfG5BMnC8NrcpOk4f9QYTTfTL5v93g=";
   };
 
   vendorHash = "sha256-mUifSJ8IalfzqQHeDpFp0jbtZDr7OWPq16st9RJVu7U=";
