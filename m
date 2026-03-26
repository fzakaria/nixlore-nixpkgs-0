From: "Slendi" <slendi@socopon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcli: 2.10.0 -> 2.11.0
Date: Thu, 26 Mar 2026 11:40:57 +0000
Message-ID: <503717.patch.9c6c39e5fd8e@nixpkgs.nixlore.dev>
In-Reply-To: <503717@nixpkgs.nixlore.dev>
References: <503717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503717/commits/9c6c39e5fd8e8815d4418c38a0f538b397c6fb10
X-GitHub-Login: slendidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Slendi <slendi@socopon.com>
---
 pkgs/by-name/gc/gcli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcli/package.nix b/pkgs/by-name/gc/gcli/package.nix
index ce68dfada20c..3dfaee7f72d9 100644
--- a/pkgs/by-name/gc/gcli/package.nix
+++ b/pkgs/by-name/gc/gcli/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gcli";
-  version = "2.10.0";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "herrhotzenplotz";
     repo = "gcli";
     rev = "v${version}";
-    hash = "sha256-2L6/ZYxRY2xrTxr/oD02xCRqdk7VWrPlFwr8wU8C2x8=";
+    hash = "sha256-KTXAmwLTOGvFlJ52w6PplVlF72CC5JJheGlhJirh2+I=";
   };
 
   nativeBuildInputs = [
