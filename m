From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartoMinimal: 1.10.18 -> 1.11.9
Date: Tue, 06 Oct 2026 13:51:35 +0000
Message-ID: <570879.patch.ec2e9efed2fc@nixpkgs.nixlore.dev>
In-Reply-To: <570879@nixpkgs.nixlore.dev>
References: <570879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570879/commits/ec2e9efed2fcea4489ed08e8d734c0b5583440c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quarto/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index 30ecca6d5ea9..a695b304908b 100644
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
 
