From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkcs11-provider: 1.0 -> 1.1
Date: Sat, 20 Sep 2025 17:21:07 +0000
Message-ID: <444707.patch.56c08d9f5488@nixpkgs.nixlore.dev>
In-Reply-To: <444707@nixpkgs.nixlore.dev>
References: <444707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444707/commits/56c08d9f54881bd0c3c8c692b4865b423a2f945c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkcs11-provider/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pk/pkcs11-provider/package.nix b/pkgs/by-name/pk/pkcs11-provider/package.nix
index 8b5dcfe34df1..975bb04bbf4d 100644
--- a/pkgs/by-name/pk/pkcs11-provider/package.nix
+++ b/pkgs/by-name/pk/pkcs11-provider/package.nix
@@ -22,14 +22,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "pkcs11-provider";
-  version = "1.0";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "latchset";
     repo = "pkcs11-provider";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-Q9dmzYDBco+LLVWdORFTjRyk0RX8qhmZ1m+Kgfeyr04=";
+    hash = "sha256-QXEwDl6pk8G5ba8lD4uYw2QuD3qS/sgd1od8crHct2s=";
   };
 
   buildInputs = [
