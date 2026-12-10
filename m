From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zircolite: 4.9.0 -> 4.10.2
Date: Thu, 10 Dec 2026 12:29:50 +0000
Message-ID: <600324.patch.76c58861c0e1@nixpkgs.nixlore.dev>
In-Reply-To: <600324@nixpkgs.nixlore.dev>
References: <600324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600324/commits/76c58861c0e121a81c02df03a63e0b04c83ba0c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zircolite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zircolite/package.nix b/pkgs/by-name/zi/zircolite/package.nix
index 5cd9d121a1ac..f599bf243afb 100644
--- a/pkgs/by-name/zi/zircolite/package.nix
+++ b/pkgs/by-name/zi/zircolite/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "zircolite";
-  version = "4.9.0";
+  version = "4.10.2";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "wagga40";
     repo = "Zircolite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-03vXExGRQLbcQLLBlG8OKocv3DFHd5xv8ZB2cYIfJfU=";
+    hash = "sha256-gJIWKXRx28v8/iZjfCLvEgRcGclQ5aQJ3njSljrauh8=";
   };
 
   __darwinAllowLocalNetworking = true;
