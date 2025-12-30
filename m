From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] complgen: 0.5.0 -> 0.6.0
Date: Tue, 30 Dec 2025 14:58:12 +0000
Message-ID: <475330.patch.fac035154464@nixpkgs.nixlore.dev>
In-Reply-To: <475330@nixpkgs.nixlore.dev>
References: <475330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475330/commits/fac035154464d593e18818e15038250c449c3794
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/complgen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/complgen/package.nix b/pkgs/by-name/co/complgen/package.nix
index 66a371ead111..7a9e8bc88501 100644
--- a/pkgs/by-name/co/complgen/package.nix
+++ b/pkgs/by-name/co/complgen/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "complgen";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "adaszko";
     repo = "complgen";
     rev = "v${version}";
-    hash = "sha256-GgGFlrAJN9w+bsoXmVJaYUyx/ViH9m4E4EeJlmWRo6o=";
+    hash = "sha256-d5D2Vq8B3MDQEYRcoYDJ1yx1CH9PX/ipwPJD8QNBTOQ=";
   };
 
-  cargoHash = "sha256-JexvR/djdRGq3BsOWfEhFCbTe3OaP/jqQgiO+RkK1Tg=";
+  cargoHash = "sha256-8JiyVypioVM0tKl2P6QSKM/HMpJjt+tzpmSBZAucQxM=";
 
   meta = {
     description = "Generate {bash,fish,zsh} completions from a single EBNF-like grammar";
