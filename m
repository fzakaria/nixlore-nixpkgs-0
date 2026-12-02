From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-native: 2.4.21 -> 2.5.0
Date: Wed, 02 Dec 2026 15:57:25 +0000
Message-ID: <596684.patch.e564b0705c44@nixpkgs.nixlore.dev>
In-Reply-To: <596684@nixpkgs.nixlore.dev>
References: <596684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596684/commits/e564b0705c446fc370afe0650c3980820d3d22fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin-native/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kotlin-native/package.nix b/pkgs/by-name/ko/kotlin-native/package.nix
index a1fb48d4a85c..38f1ef787b12 100644
--- a/pkgs/by-name/ko/kotlin-native/package.nix
+++ b/pkgs/by-name/ko/kotlin-native/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation rec {
   pname = "kotlin-native";
-  version = "2.4.21";
+  version = "2.5.0";
 
   src =
     let
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
         {
           "macos-aarch64" = "sha256-v07bUm2R4X0IYhAvaSUFJdeI55AR+GwsZDYnSa3yYK4=";
           "macos-x86_64" = "sha256-dBeZ8WOtJA9/5U+uUzRJDFqKj8qbnp05SV20l7Txdjw=";
-          "linux-x86_64" = "sha256-STXYyNqQotKo/1HafSwmTA1gJuHTWo8WniGNkgmWVng=";
+          "linux-x86_64" = "sha256-H0VgNZIhHwvVwj0x+YRmJd5LwWpox8UAEeLhqCeCwlM=";
         }
         .${arch};
     in
