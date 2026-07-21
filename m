From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numkong: 7.7.0 -> 7.8.0
Date: Tue, 21 Jul 2026 23:24:52 +0000
Message-ID: <544367.patch.1d732eb4d9c6@nixpkgs.nixlore.dev>
In-Reply-To: <544367@nixpkgs.nixlore.dev>
References: <544367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544367/commits/1d732eb4d9c6e935adae377d06a2ae0ebcc03264
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numkong/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/numkong/package.nix b/pkgs/by-name/nu/numkong/package.nix
index af5ed0c42a5d..b8a15d2a6653 100644
--- a/pkgs/by-name/nu/numkong/package.nix
+++ b/pkgs/by-name/nu/numkong/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "numkong";
-  version = "7.7.0";
+  version = "7.8.0";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ashvardanian";
     repo = "NumKong";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JZafqqq3jDX+iim2DvyuavuvZ0wrPLIU+hcrOiT1L84=";
+    hash = "sha256-E6RJ0pjcyE8fYxd/5gE89bQUz9crcAnSB1NZowCsviM=";
   };
 
   nativeBuildInputs = [ cmake ];
