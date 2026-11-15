From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.161.0 -> 1.163.0
Date: Sun, 15 Nov 2026 23:24:19 +0000
Message-ID: <588796.patch.98c200bb0991@nixpkgs.nixlore.dev>
In-Reply-To: <588796@nixpkgs.nixlore.dev>
References: <588796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588796/commits/98c200bb09917bfbe5436dce01de1eb72e4e786f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circt/package.nix | 4 ++--
 pkgs/by-name/ci/circt/sv-lang.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index 5fa68d5082f6..f9c8b7f3b8c4 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -26,12 +26,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "circt";
-  version = "1.161.0";
+  version = "1.163.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     tag = "firtool-${finalAttrs.version}";
-    hash = "sha256-OUnFe6RwACzY+gf2fGEJxhitaQWApreg8tV/nda6+ek=";
+    hash = "sha256-NKOLTyQjCN/oVO9LGl+a7B5Ugkf8uGRgIDqEm2y8464=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/by-name/ci/circt/sv-lang.nix b/pkgs/by-name/ci/circt/sv-lang.nix
index 7146976e11b6..6b24750c69e8 100644
--- a/pkgs/by-name/ci/circt/sv-lang.nix
+++ b/pkgs/by-name/ci/circt/sv-lang.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "MikePopoloski";
     repo = "slang";
     rev = "44dc55f99b9c64971893013e7931e643fbedcf23";
-    hash = "sha256-tKse5rV5kHZmCOb8Zb8k4bOw4wN3pDfY5exdpva57bU=";
+    hash = "sha256-lp1rG/p3cnr6BYqIqsinF0dNo3ihzMWMHAuH1HgPM6s=";
   };
 
   __structuredAttrs = true;
