From: "G4BVEI" <gabdaveiga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Go version from 1.26.1 to 1.26.2
Date: Fri, 10 Apr 2026 17:58:40 +0000
Message-ID: <508699.patch.f496053dacba@nixpkgs.nixlore.dev>
In-Reply-To: <508699@nixpkgs.nixlore.dev>
References: <508699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508699/commits/f496053dacba6965d96ff538b5b6b6bc172333b8
X-GitHub-Login: G4BVEI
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
