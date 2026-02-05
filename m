From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbedit: 15.5.3 -> 15.5.4
Date: Thu, 05 Feb 2026 15:22:05 +0000
Message-ID: <487288.patch.3b89b6fd9cfc@nixpkgs.nixlore.dev>
In-Reply-To: <487288@nixpkgs.nixlore.dev>
References: <487288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487288/commits/3b89b6fd9cfcaf7c15a1eb978e83a0c363090a73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7793bfc0b8ac6d1c2a33f825653aca8f74fd7d6a)
---
 pkgs/by-name/bb/bbedit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bb/bbedit/package.nix b/pkgs/by-name/bb/bbedit/package.nix
index 2c39f1e6ca57..4609b860fbef 100644
--- a/pkgs/by-name/bb/bbedit/package.nix
+++ b/pkgs/by-name/bb/bbedit/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bbedit";
-  version = "15.5.3";
+  version = "15.5.4";
 
   src = fetchurl {
     url = "https://s3.amazonaws.com/BBSW-download/BBEdit_${finalAttrs.version}.dmg";
-    hash = "sha256-8TSn0+mbvv+55Jh1VCvTfl+rNSzG9TjlQq5vA71wVmw=";
+    hash = "sha256-GMPgnT14L7bTQ8XlUlV8syrspW1mzUs8yyqr148NLq8=";
   };
 
   sourceRoot = ".";
