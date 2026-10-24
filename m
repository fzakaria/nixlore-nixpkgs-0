From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-native: 2.2.21 -> 2.4.21
Date: Sat, 24 Oct 2026 21:26:58 +0000
Message-ID: <578507.patch.aaccb61c1879@nixpkgs.nixlore.dev>
In-Reply-To: <578507@nixpkgs.nixlore.dev>
References: <578507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578507/commits/aaccb61c18799288d355ab114ee65705453518f1
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin-native/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/kotlin-native/package.nix b/pkgs/by-name/ko/kotlin-native/package.nix
index ea5ea5368aec..a1fb48d4a85c 100644
--- a/pkgs/by-name/ko/kotlin-native/package.nix
+++ b/pkgs/by-name/ko/kotlin-native/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation rec {
   pname = "kotlin-native";
-  version = "2.2.21";
+  version = "2.4.21";
 
   src =
     let
@@ -26,9 +26,9 @@ stdenv.mkDerivation rec {
       getHash =
         arch:
         {
-          "macos-aarch64" = "sha256-UnDl9wj/7RXrEaApuAaLczIfz0lscQPf+pCeSdJxJeY=";
-          "macos-x86_64" = "sha256-mmsBQrx0yKqvvhnD8CU+oxqhWsOT1RzvzSniN3CeG7g=";
-          "linux-x86_64" = "sha256-oTW6qe+SklxcKu8gwc8DZzTKj+L65duYYXO+uWp6gfg=";
+          "macos-aarch64" = "sha256-v07bUm2R4X0IYhAvaSUFJdeI55AR+GwsZDYnSa3yYK4=";
+          "macos-x86_64" = "sha256-dBeZ8WOtJA9/5U+uUzRJDFqKj8qbnp05SV20l7Txdjw=";
+          "linux-x86_64" = "sha256-STXYyNqQotKo/1HafSwmTA1gJuHTWo8WniGNkgmWVng=";
         }
         .${arch};
     in
