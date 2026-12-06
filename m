From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quarto: 1.10.18 -> 1.11.9; add ulysseszhan to maintainers
Date: Sun, 06 Dec 2026 22:50:29 +0000
Message-ID: <598493.patch.5f386948e3e5@nixpkgs.nixlore.dev>
In-Reply-To: <598493@nixpkgs.nixlore.dev>
References: <598493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598493/commits/5f386948e3e53b732bd5a2f72d335a93ab175840
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
(cherry picked from commit ab01d6cd392cc7aaacc91afb570637d85dfcb254)
---
 pkgs/by-name/qu/quarto/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index 30ecca6d5ea9..de3489db84bd 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -53,7 +53,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "quarto";
-  version = "1.10.18";
+  version = "1.11.9";
 
   src =
     finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
@@ -161,16 +161,16 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       x86_64-linux = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-amd64.tar.gz";
-        hash = "sha256-r60HG1vSLALy0wBpV0MYnTZQ4FN6Uwc+ZUtjDP8rDHM=";
+        hash = "sha256-nQN7qjs4/6xyF+3KHS5TdgsPq01XSSIHQKMgVuA6FTA=";
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-arm64.tar.gz";
-        hash = "sha256-9qB99o4lMwtd809l099mvKYFrM47gwxZOljpGITUz2w=";
+        hash = "sha256-ipbaiQJsjLoPwmB/YtmYNuroxbZUZbXUdq8W9UwQ0ZE=";
       };
       # the macOS asset is a universal binary carrying both architectures
       aarch64-darwin = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-macos.tar.gz";
-        hash = "sha256-3danGp4ESKsV+2VbxYnhHLZYmiSOw1zNf39EE3UxaI4=";
+        hash = "sha256-n8JIgfY3YS2A7b8W1i8BAB/HlFqaDGrCRxmQApAeCm0=";
       };
     };
 
@@ -225,6 +225,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       mrtarantoga
+      ulysseszhan
     ];
     platforms = builtins.attrNames finalAttrs.passthru.sources;
     sourceProvenance = with lib.sourceTypes; [
