From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dlib: 20.0.1 -> 20.1
Date: Sun, 15 Nov 2026 00:02:29 +0000
Message-ID: <588406.patch.d470063fff31@nixpkgs.nixlore.dev>
In-Reply-To: <588406@nixpkgs.nixlore.dev>
References: <588406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588406/commits/d470063fff318f81bd32c3a0d34126592a68d078
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dlib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dl/dlib/package.nix b/pkgs/by-name/dl/dlib/package.nix
index bd8a63cb6f50..4cbea2b7c4c8 100644
--- a/pkgs/by-name/dl/dlib/package.nix
+++ b/pkgs/by-name/dl/dlib/package.nix
@@ -22,7 +22,7 @@
 }@inputs:
 (if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv).mkDerivation (finalAttrs: {
   pname = "dlib";
-  version = "20.0.1";
+  version = "20.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -31,7 +31,7 @@
     owner = "davisking";
     repo = "dlib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Obu8054M28yoC800+p+O5sYQzm7dd2VfcRtHmitdDIk=";
+    hash = "sha256-zu4su+SCkQJwne19SfS5SlD93okgjmW1/vyhlRI2TXA=";
   };
 
   postPatch = ''
