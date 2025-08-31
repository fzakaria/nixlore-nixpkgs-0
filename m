From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] statix: update github username NerdyPepper -> oppiliappan
Date: Sun, 31 Aug 2025 14:29:11 +0000
Message-ID: <438928.patch.1b529318735b@nixpkgs.nixlore.dev>
In-Reply-To: <438928@nixpkgs.nixlore.dev>
References: <438928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438928/commits/1b529318735ba9d9822fd968ef55438e7a43f6b3
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index 764252f1b880..47584707d2fa 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage rec {
   version = "0.5.8";
 
   src = fetchFromGitHub {
-    owner = "nerdypepper";
+    owner = "oppiliappan";
     repo = "statix";
     rev = "v${version}";
     sha256 = "sha256-bMs3XMiGP6sXCqdjna4xoV6CANOIWuISSzCaL5LYY4c=";
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Lints and suggestions for the nix programming language";
-    homepage = "https://github.com/nerdypepper/statix";
+    homepage = "https://github.com/oppiliappan/statix";
     license = licenses.mit;
     mainProgram = "statix";
     maintainers = with maintainers; [
