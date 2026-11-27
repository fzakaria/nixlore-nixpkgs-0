From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.163.0 -> 1.164.0
Date: Fri, 27 Nov 2026 12:22:33 +0000
Message-ID: <594078.patch.7f73c4779788@nixpkgs.nixlore.dev>
In-Reply-To: <594078@nixpkgs.nixlore.dev>
References: <594078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594078/commits/7f73c4779788f4c63980b0a73206d8142d48833d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index f9c8b7f3b8c4..d0af75389c01 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -26,12 +26,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "circt";
-  version = "1.163.0";
+  version = "1.164.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     tag = "firtool-${finalAttrs.version}";
-    hash = "sha256-NKOLTyQjCN/oVO9LGl+a7B5Ugkf8uGRgIDqEm2y8464=";
+    hash = "sha256-ns526rwgRbQBAaYZfFauCa+WCwjoDILK31/eeu+BddY=";
     fetchSubmodules = true;
   };
 
