From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] koka: update executableHaskellDepends
Date: Sun, 27 Jul 2025 07:06:15 +0000
Message-ID: <428791.patch.0b5647dabd4a@nixpkgs.nixlore.dev>
In-Reply-To: <428791@nixpkgs.nixlore.dev>
References: <428791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428791/commits/0b5647dabd4a17cd03f43dc73143d63c13957cce
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koka/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koka/package.nix b/pkgs/by-name/ko/koka/package.nix
index c761f3ca3126..960eab8b3f0d 100644
--- a/pkgs/by-name/ko/koka/package.nix
+++ b/pkgs/by-name/ko/koka/package.nix
@@ -56,16 +56,16 @@ haskellPackages.mkDerivation {
   ];
 
   executableHaskellDepends = with haskellPackages; [
+    FloatingHex
     aeson
     array
     async
     base
     bytestring
     co-log-core
-    cond
     containers
     directory
-    FloatingHex
+    hashable
     isocline
     lens
     lsp
@@ -74,6 +74,7 @@ haskellPackages.mkDerivation {
     network-simple
     parsec
     process
+    stm
     text
     text-rope
     time
