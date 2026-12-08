From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bolt-launcher: 0.24.0 -> 0.25.1
Date: Tue, 08 Dec 2026 00:34:36 +0000
Message-ID: <599029.patch.9971c98d3bd1@nixpkgs.nixlore.dev>
In-Reply-To: <599029@nixpkgs.nixlore.dev>
References: <599029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599029/commits/9971c98d3bd1233e54f7abe64533907ee2d3832c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 3e7a8d6601f7..c02c8eb31adb 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -51,14 +51,14 @@ in
 let
   bolt = stdenv.mkDerivation (finalAttrs: {
     pname = "bolt-launcher";
-    version = "0.24.0";
+    version = "0.25.1";
 
     src = fetchFromCodeberg {
       owner = "AdamCake";
       repo = "Bolt";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-z/0rurPX/Om1sXkA3pGcmmbCPk8CONV70eBHGT5nuoc=";
+      hash = "sha256-bR5m178BcEwNf2Z2L5auAYJYTX5NNDwE3RqM/YArUKU=";
     };
 
     nativeBuildInputs = [
