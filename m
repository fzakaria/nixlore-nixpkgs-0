From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-du: nixVersions.nix_2_24 -> nixVersions.nix_2_28
Date: Wed, 16 Jul 2025 19:51:13 +0000
Message-ID: <425890.patch.b5359b20f2cc@nixpkgs.nixlore.dev>
In-Reply-To: <425890@nixpkgs.nixlore.dev>
References: <425890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425890/commits/b5359b20f2ccf620822c95cba17db5a4756b7432
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of nix-du supports building with 2.28
and 2.24 is being gradually phased out.
---
 pkgs/by-name/ni/nix-du/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-du/package.nix b/pkgs/by-name/ni/nix-du/package.nix
index a8e3d4cdd12f..27e8c487230e 100644
--- a/pkgs/by-name/ni/nix-du/package.nix
+++ b/pkgs/by-name/ni/nix-du/package.nix
@@ -25,13 +25,13 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = true;
   nativeCheckInputs = [
-    nixVersions.nix_2_24
+    nixVersions.nix_2_28
     graphviz
   ];
 
   buildInputs = [
     boost
-    nixVersions.nix_2_24
+    nixVersions.nix_2_28
     nlohmann_json
   ];
 
