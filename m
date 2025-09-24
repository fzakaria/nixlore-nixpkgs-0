From: "caramel3032" <caramel3032@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basicswap: 0.14.4 -> 0.14.6
Date: Wed, 24 Sep 2025 17:20:20 +0000
Message-ID: <445842.patch.90dc59ba2b88@nixpkgs.nixlore.dev>
In-Reply-To: <445842@nixpkgs.nixlore.dev>
References: <445842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445842/commits/90dc59ba2b88162cb04fc0d1a109288829f383ec
X-GitHub-Login: caramel3032
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basicswap/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index b075824140ad..5f40c3ab5ba0 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -58,14 +58,14 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "basicswap";
-  version = "0.14.4";
+  version = "0.14.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "basicswap";
     repo = "basicswap";
     tag = "v${version}";
-    hash = "sha256-UhuBTbGULImqRSsbg0QNb3yvnN7rnSzycweDLbqrW+8=";
+    hash = "sha256-ynqwbWDdqBSXf3RKVAQwiHNxltkeMhbzdfNGvAemD6U=";
   };
 
   postPatch = ''
@@ -90,6 +90,7 @@ python3Packages.buildPythonApplication rec {
     pycryptodome
     pysocks
     mnemonic
+    websocket-client
   ];
 
   postInstall = ''
