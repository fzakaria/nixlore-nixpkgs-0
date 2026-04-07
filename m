From: "Leon Klingele" <git@leonklingele.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_26: 1.26.1 -> 1.26.2
Date: Tue, 07 Apr 2026 19:41:48 +0000
Message-ID: <507704.patch.5184d1a93ca3@nixpkgs.nixlore.dev>
In-Reply-To: <507704@nixpkgs.nixlore.dev>
References: <507704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507704/commits/5184d1a93ca3d7fdb75320cecaae87eaeebc2a26
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index 57c3227d5f76..003798243198 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.26.1";
+  version = "1.26.2";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-MXIpPQSyCdwRRGmOe6E/BHf2uoxf/QvmbCD9vJeF37s=";
+    hash = "sha256-LpHrtpR6lulDb7KzkmqIAu/mOm03Xf/sT4Kqnb1v1Ds=";
   };
 
   strictDeps = true;
