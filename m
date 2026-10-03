From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddnet: 20.0 -> 20.1.1
Date: Sat, 03 Oct 2026 18:13:11 +0000
Message-ID: <569915.patch.21abac802cdf@nixpkgs.nixlore.dev>
In-Reply-To: <569915@nixpkgs.nixlore.dev>
References: <569915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569915/commits/21abac802cdf42e1fd51bccf8594387badf2c271
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ddnet.org/downloads/#20.1.1
https://github.com/ddnet/ddnet/compare/20.0...20.1.1

also add myself as maintainer as offered in https://github.com/NixOS/nixpkgs/pull/557747#issuecomment-5464310186

(cherry picked from commit 602483c48d525c777ccf634a74b53f3e3e9a6971)
---
 pkgs/by-name/dd/ddnet/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
index 843c71ed2cc3..cc721735a461 100644
--- a/pkgs/by-name/dd/ddnet/package.nix
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "20.0";
+  version = "20.1.1";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = "ddnet";
     tag = version;
-    hash = "sha256-xFz4F7Gh8H3qxe6axjDHg0lg9aDbmLjNpzRHqdJyXUs=";
+    hash = "sha256-C9N0l8wdPduHGHDWtHiTFc634r/6Qz3fT+G963V6iso=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -130,6 +130,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       Scrumplex
       sirseruju
+      emp
     ];
     mainProgram = "DDNet${lib.optionalString (!buildClient) "-Server"}";
   };
