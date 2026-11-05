From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] liteparse: 2.17.0 -> 2.18.0
Date: Thu, 05 Nov 2026 08:12:43 +0000
Message-ID: <583510.patch.86f446a4141c@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/86f446a4141c2e375dc8e75ad1adc0ff69c6f7fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liteparse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
index 1202f9643cf8..fff3c3343de5 100644
--- a/pkgs/by-name/li/liteparse/package.nix
+++ b/pkgs/by-name/li/liteparse/package.nix
@@ -64,14 +64,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "liteparse";
-  version = "2.17.0";
+  version = "2.18.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "liteparse";
     tag = "crates-v${finalAttrs.version}";
-    hash = "sha256-46q3sGRM37lgmQ7GiVXwIhUR/Do08fwRXCU7UJNEuMc=";
+    hash = "sha256-Wx3M6IQeQG0NrrW/XgcfDiLvXP+AU6kf+47X+DgpnUw=";
   };
 
   postPatch = ''
@@ -106,7 +106,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tesseract
   ];
 
-  cargoHash = "sha256-eD96m1HRiC25+muqUZNPybloOUYbBE2+JQWHXKiTe+s=";
+  cargoHash = "sha256-YjSQDsbvq5tCBi/tO6WhYiqTlkrhztw/X8mWkhLyey8=";
   cargoBuildFlags = [
     "--package"
     "liteparse"
