From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddnet: 20.1.1 -> 20.2.1
Date: Sun, 08 Nov 2026 18:05:45 +0000
Message-ID: <585029.patch.fae5a48ed7cc@nixpkgs.nixlore.dev>
In-Reply-To: <585029@nixpkgs.nixlore.dev>
References: <585029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585029/commits/fae5a48ed7cc0902bf0ddc4cb15490fe14dd051d
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ddnet.org/downloads/#20.2.1
https://github.com/ddnet/ddnet/compare/20.1.1...20.2.1
---
 pkgs/by-name/dd/ddnet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
index cc721735a461..600ee7f5c8d5 100644
--- a/pkgs/by-name/dd/ddnet/package.nix
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "20.1.1";
+  version = "20.2.1";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = "ddnet";
     tag = version;
-    hash = "sha256-C9N0l8wdPduHGHDWtHiTFc634r/6Qz3fT+G963V6iso=";
+    hash = "sha256-ywPd+Z8aBvQLvpMFm5yFkfF2e1166bI9rsPUv2Ltufs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
