From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] outfly: update to 0.15.0
Date: Mon, 20 Oct 2025 14:49:12 +0000
Message-ID: <453887.patch.f31d73096bd1@nixpkgs.nixlore.dev>
In-Reply-To: <453887@nixpkgs.nixlore.dev>
References: <453887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453887/commits/f31d73096bd135d59ec4c56eecbffe18acae62e9
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outfly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
index 100b5810e37d..1ea75314e8da 100644
--- a/pkgs/by-name/ou/outfly/package.nix
+++ b/pkgs/by-name/ou/outfly/package.nix
@@ -17,12 +17,12 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "outfly";
-  version = "0.14.0";
+  version = "0.15.0";
   src = fetchFromCodeberg {
     owner = "outfly";
     repo = "outfly";
     tag = "v${version}";
-    hash = "sha256-FRvu3FgbT3i5888ll573nhb7naYx04Oi8nrcfgEHxUo=";
+    hash = "sha256-BOm5SxpWowq5LCTqRqDkbKGPnZo0pJYz8w3kB/WnH9M=";
   };
 
   runtimeInputs = [
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage rec {
     --add-rpath ${lib.makeLibraryPath runtimeInputs}
   '';
 
-  cargoHash = "sha256-5t6PPlfV/INqb4knz1Bv6dqw47RxUmVO0DSlQNUIQL4=";
+  cargoHash = "sha256-UXqS4JfKuLxeTW1MDMnKLzw8oHf1Gpgv8SktTtf12mc=";
 
   desktopItems = [
     (makeDesktopItem {
