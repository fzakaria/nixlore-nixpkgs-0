From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fertilizer: 0.3.0 -> 0.3.2
Date: Thu, 11 Jun 2026 10:15:37 +0000
Message-ID: <530684.patch.0e159412f8e1@nixpkgs.nixlore.dev>
In-Reply-To: <530684@nixpkgs.nixlore.dev>
References: <530684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530684/commits/0e159412f8e1e9685c56f39d3d0f4fe467c6d305
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fertilizer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fertilizer/package.nix b/pkgs/by-name/fe/fertilizer/package.nix
index 1a3f8608e588..55048e8cf58d 100644
--- a/pkgs/by-name/fe/fertilizer/package.nix
+++ b/pkgs/by-name/fe/fertilizer/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "fertilizer";
-  version = "0.3.0";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moleculekayak";
     repo = "fertilizer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sDoAjEiKxHf+HtFLZr6RwuXN+rl0ZQnFUoQ09QiE6Xc=";
+    hash = "sha256-dPTR3GfofXBV1gwQ8Xdl8Dyz23CU9qBLAahwpxj8z+Q=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
