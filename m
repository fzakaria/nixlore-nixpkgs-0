From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-native: 2.4.21 -> 2.5.0
Date: Thu, 03 Dec 2026 14:57:44 +0000
Message-ID: <597079.patch.6d1b3845e57a@nixpkgs.nixlore.dev>
In-Reply-To: <597079@nixpkgs.nixlore.dev>
References: <597079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597079/commits/6d1b3845e57a334d448ba2482878e45800317c31
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin-native/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/kotlin-native/package.nix b/pkgs/by-name/ko/kotlin-native/package.nix
index a1fb48d4a85c..89614e0587cd 100644
--- a/pkgs/by-name/ko/kotlin-native/package.nix
+++ b/pkgs/by-name/ko/kotlin-native/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation rec {
   pname = "kotlin-native";
-  version = "2.4.21";
+  version = "2.5.0";
 
   src =
     let
@@ -26,9 +26,9 @@ stdenv.mkDerivation rec {
       getHash =
         arch:
         {
-          "macos-aarch64" = "sha256-v07bUm2R4X0IYhAvaSUFJdeI55AR+GwsZDYnSa3yYK4=";
-          "macos-x86_64" = "sha256-dBeZ8WOtJA9/5U+uUzRJDFqKj8qbnp05SV20l7Txdjw=";
-          "linux-x86_64" = "sha256-STXYyNqQotKo/1HafSwmTA1gJuHTWo8WniGNkgmWVng=";
+          "macos-aarch64" = "sha256-cMXp/QZ7P2h6ufF2hCs1OXLL1nWUXPLtSh8pjCERLRk=";
+          "macos-x86_64" = "sha256-ABnfxLMtY8E5KqJkrtIlPB4ML7CSFvjizCabv7i7SbU=";
+          "linux-x86_64" = "sha256-H0VgNZIhHwvVwj0x+YRmJd5LwWpox8UAEeLhqCeCwlM=";
         }
         .${arch};
     in
