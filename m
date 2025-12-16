From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-native: 2.2.21 -> 2.4.21
Date: Tue, 16 Dec 2025 14:30:08 +0000
Message-ID: <471365.patch.130d90e8b85d@nixpkgs.nixlore.dev>
In-Reply-To: <471365@nixpkgs.nixlore.dev>
References: <471365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471365/commits/130d90e8b85d7840330c0ee9e631bd56a09119b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/kotlin/native.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/kotlin/native.nix b/pkgs/development/compilers/kotlin/native.nix
index ea5ea5368aec..317d13709af7 100644
--- a/pkgs/development/compilers/kotlin/native.nix
+++ b/pkgs/development/compilers/kotlin/native.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation rec {
   pname = "kotlin-native";
-  version = "2.2.21";
+  version = "2.4.21";
 
   src =
     let
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
         {
           "macos-aarch64" = "sha256-UnDl9wj/7RXrEaApuAaLczIfz0lscQPf+pCeSdJxJeY=";
           "macos-x86_64" = "sha256-mmsBQrx0yKqvvhnD8CU+oxqhWsOT1RzvzSniN3CeG7g=";
-          "linux-x86_64" = "sha256-oTW6qe+SklxcKu8gwc8DZzTKj+L65duYYXO+uWp6gfg=";
+          "linux-x86_64" = "sha256-STXYyNqQotKo/1HafSwmTA1gJuHTWo8WniGNkgmWVng=";
         }
         .${arch};
     in
