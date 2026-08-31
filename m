From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theclicker: 0.3.1 -> 0.4.0
Date: Mon, 31 Aug 2026 18:58:02 +0000
Message-ID: <558505.patch.bc45325f7269@nixpkgs.nixlore.dev>
In-Reply-To: <558505@nixpkgs.nixlore.dev>
References: <558505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558505/commits/bc45325f72696a26174349fe0b9b729c5d905c4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theclicker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/theclicker/package.nix b/pkgs/by-name/th/theclicker/package.nix
index 589b4fb37ea3..c4644186e6d8 100644
--- a/pkgs/by-name/th/theclicker/package.nix
+++ b/pkgs/by-name/th/theclicker/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "theclicker";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "konkitoman";
     repo = "autoclicker";
     tag = finalAttrs.version;
-    hash = "sha256-iD9v0HY/2Q0oeUmJwyfXNuEsmIJDV2M+dzpJ1z6TaF0=";
+    hash = "sha256-Bro7zpEDxkkvgNDhZEKLjogRD16Y3xtvG/TH1mqL8do=";
   };
 
-  cargoHash = "sha256-YdeAG6+p/8MzvqEAyfzGktmnxw7hGvV/gGFg6uMwD5A=";
+  cargoHash = "sha256-l96yC/0ibapTjcJIvNtV28VqcUNUC+PrmEqvhtxwPHQ=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
