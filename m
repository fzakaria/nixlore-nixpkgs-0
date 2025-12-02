From: "Leon Klingele" <git@leonklingele.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_25: 1.25.4 -> 1.25.5
Date: Tue, 02 Dec 2025 23:46:41 +0000
Message-ID: <467315.patch.865a0dec3794@nixpkgs.nixlore.dev>
In-Reply-To: <467315@nixpkgs.nixlore.dev>
References: <467315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467315/commits/865a0dec379477e80d36754a2be72b1ecd9e270e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1160854ac7ddd47f874008a772a1453c2183fc3a)
---
 pkgs/development/compilers/go/1.25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.25.nix b/pkgs/development/compilers/go/1.25.nix
index e807f81f4ab7..1a1455966f23 100644
--- a/pkgs/development/compilers/go/1.25.nix
+++ b/pkgs/development/compilers/go/1.25.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.25.4";
+  version = "1.25.5";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-FgBDt/F7bWC1A2lDaRf9qNUDRkC6Oa4kMca5WoicyYw=";
+    hash = "sha256-IqX9CpHvzSihsFNxBrmVmygEth9Zw3WLUejlQpwalU8=";
   };
 
   strictDeps = true;
