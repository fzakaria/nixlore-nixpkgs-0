From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixelorama: 1.2.3 -> 1.2.4
Date: Fri, 13 Nov 2026 00:38:20 +0000
Message-ID: <587446.patch.b2c5ce84af38@nixpkgs.nixlore.dev>
In-Reply-To: <587446@nixpkgs.nixlore.dev>
References: <587446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587446/commits/b2c5ce84af38208ae69e402cf965e762a69df7f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelorama/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixelorama/package.nix b/pkgs/by-name/pi/pixelorama/package.nix
index 180a535dc8b4..edf0ec0b266b 100644
--- a/pkgs/by-name/pi/pixelorama/package.nix
+++ b/pkgs/by-name/pi/pixelorama/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixelorama";
-  version = "1.2.3";
+  version = "1.2.4";
 
   src = fetchFromGitHub {
     owner = "Orama-Interactive";
     repo = "Pixelorama";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-StYW7eDcUP7eY/6DMbCxWwznTndwB7qBNFnxKIcdsHM=";
+    hash = "sha256-9pAUorRVnkevVlS8EhwO+cPkyoyfF9WsSZ8B1KJCLUA=";
   };
 
   strictDeps = true;
