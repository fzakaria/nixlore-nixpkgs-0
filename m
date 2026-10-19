From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdcat: 2.18.0 -> 2.19.0
Date: Mon, 19 Oct 2026 11:56:27 +0000
Message-ID: <575973.patch.3c8708d9f52a@nixpkgs.nixlore.dev>
In-Reply-To: <575973@nixpkgs.nixlore.dev>
References: <575973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575973/commits/3c8708d9f52a0a863fb42a250ceeecd2569a689f
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdcat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdcat/package.nix b/pkgs/by-name/md/mdcat/package.nix
index 2c7857a71bc3..8630cdea96ba 100644
--- a/pkgs/by-name/md/mdcat/package.nix
+++ b/pkgs/by-name/md/mdcat/package.nix
@@ -15,13 +15,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mdcat";
-  version = "2.18.0";
+  version = "2.19.0";
 
   src = fetchFromGitHub {
     owner = "BIRSAx2";
     repo = "mdcat";
     rev = "mdcat-${version}";
-    hash = "sha256-wCWyOSiKvKEJltswRoZuzo+6Pfs+dS4V7uCCXukB7aE=";
+    hash = "sha256-DJa6NPO8P5AjtVh7AuEZSPFN5pGuis3SIZI7rX00Eik=";
   };
 
   nativeBuildInputs = [
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
     openssl
   ];
 
-  cargoHash = "sha256-ujwqV0LSHxW9lWigHr7B6CeSL3PAVWgc2g4ZggNpHJg=";
+  cargoHash = "sha256-QU8TNWPN29aFGvwd8DXAfdZPub9aczXBRQ+vUcIBGBM=";
 
   nativeCheckInputs = [
     # mdpick test pipes through `less -r`
