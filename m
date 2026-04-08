From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt: 0.11.0 -> 0.12.3
Date: Wed, 08 Apr 2026 22:20:28 +0000
Message-ID: <508089.patch.7d9811274647@nixpkgs.nixlore.dev>
In-Reply-To: <508089@nixpkgs.nixlore.dev>
References: <508089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508089/commits/7d9811274647dd732eb72aea799e7e63d1824b0b
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basalt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/basalt/package.nix b/pkgs/by-name/ba/basalt/package.nix
index 2c6bd57da2e8..2d7073d093fa 100644
--- a/pkgs/by-name/ba/basalt/package.nix
+++ b/pkgs/by-name/ba/basalt/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "basalt";
-  version = "0.11.0";
+  version = "0.12.3";
 
   src = fetchFromGitHub {
     owner = "erikjuhani";
     repo = "basalt";
     tag = "basalt/v${finalAttrs.version}";
-    hash = "sha256-+bkONCG4PSa266r0am2sjtz2WJXdhwijfJ8Uz3iEk68=";
+    hash = "sha256-akCCYx9SGx6pp99/x1uY2CcvtQW7IPIbXS2l617ygwE=";
   };
 
-  cargoHash = "sha256-7jkeDZhGoufY1lHnhc2yKz2ulBf/nlV4ngY2XRSHF+4=";
+  cargoHash = "sha256-gFVEY6lqFN2XzjlUPqB9evd9uKfzx2SDpfNjA1qGNhY=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
