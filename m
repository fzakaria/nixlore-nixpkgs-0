From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] ddnet: 20.1.1 -> 20.2.1
Date: Sat, 14 Nov 2026 11:34:57 +0000
Message-ID: <588094.patch.b29eb1047e6c@nixpkgs.nixlore.dev>
In-Reply-To: <588094@nixpkgs.nixlore.dev>
References: <588094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588094/commits/b29eb1047e6cb736fe91e414980b69477d07c9c2
X-GitHub-Login: Klipar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ddnet.org/downloads/#20.2.1
https://github.com/ddnet/ddnet/compare/20.1.1...20.2.1

(cherry picked from commit fae5a48ed7cc0902bf0ddc4cb15490fe14dd051d)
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
