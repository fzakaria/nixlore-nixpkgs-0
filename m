From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] krunvm: 0.2.6 -> 0.2.7
Date: Mon, 09 Nov 2026 02:05:18 +0000
Message-ID: <585219.patch.13dffc7ab9ad@nixpkgs.nixlore.dev>
In-Reply-To: <585219@nixpkgs.nixlore.dev>
References: <585219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585219/commits/13dffc7ab9ad0e92dbaedb0efb669faea87d007d
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libkrun/krunvm/compare/v0.2.6...v0.2.7
---
 pkgs/by-name/kr/krunvm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kr/krunvm/package.nix b/pkgs/by-name/kr/krunvm/package.nix
index ccc5c7e136c3..2030d2995ef1 100644
--- a/pkgs/by-name/kr/krunvm/package.nix
+++ b/pkgs/by-name/kr/krunvm/package.nix
@@ -16,18 +16,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "krunvm";
-  version = "0.2.6";
+  version = "0.2.7";
 
   src = fetchFromGitHub {
     owner = "libkrun";
     repo = "krunvm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-peOaPivQKOwioh5skPNFiA3ptHv9pSsnjpy43cms8O8=";
+    hash = "sha256-mFVvHeUW6XpJNO0Gaag0WYq+BAQYLRlejPVcm1t/2Ds=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-MRcQ0Vnd3PJqE2q981JpXPjwMUKT4t+RcOvzWptK7PQ=";
+    hash = "sha256-kBMKi3IHk6qC6KaVNXtUW0fng6iI4k2v1KcB+rRn6BI=";
   };
 
   strictDeps = true;
