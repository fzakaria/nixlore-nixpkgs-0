From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitbox: 4.50.1 -> 4.51.0
Date: Sat, 23 May 2026 16:16:58 +0000
Message-ID: <523403.patch.c4abe693bd21@nixpkgs.nixlore.dev>
In-Reply-To: <523403@nixpkgs.nixlore.dev>
References: <523403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523403/commits/c4abe693bd21f335614f9c4671eb4d745dc9c67c
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
index 8d21de6126c6..fc3e8209f629 100644
--- a/pkgs/by-name/bi/bitbox/package.nix
+++ b/pkgs/by-name/bi/bitbox/package.nix
@@ -21,14 +21,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "bitbox";
-  version = "4.50.1";
+  version = "4.51.0";
 
   src = fetchFromGitHub {
     owner = "BitBoxSwiss";
     repo = "bitbox-wallet-app";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-ZK1US/RF67QPyV0xRVIw4mecNZM/82GhWvjhJ47rKHU=";
+    hash = "sha256-/S+UIYSntUb0fyR6T/Egj6LX9TCI1l0h8gPHMntiTYU=";
   };
 
   postPatch = ''
