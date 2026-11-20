From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sneakerweb: 1.2.0 -> 1.3.0
Date: Fri, 20 Nov 2026 13:55:32 +0000
Message-ID: <590870.patch.bfed95fd01c5@nixpkgs.nixlore.dev>
In-Reply-To: <590870@nixpkgs.nixlore.dev>
References: <590870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590870/commits/bfed95fd01c5b8870a58c74ed356e6bda17bf6b7
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/worm-blossom/sneakerweb/src/tag/1.3.0/CHANGELOG.md
---
 pkgs/by-name/sn/sneakerweb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/sneakerweb/package.nix b/pkgs/by-name/sn/sneakerweb/package.nix
index 6aa0e0d45ad1..a5ef97f9144e 100644
--- a/pkgs/by-name/sn/sneakerweb/package.nix
+++ b/pkgs/by-name/sn/sneakerweb/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sneakerweb";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromCodeberg {
     owner = "worm-blossom";
     repo = "sneakerweb";
     tag = finalAttrs.version;
-    hash = "sha256-Fh3nVoHMJmsbJmG1Ps4u1bNKdbYKrPgF7GhrCOXamVw=";
+    hash = "sha256-mCPh9MmVKGujpYdGXFjvLJUN21r/roByqbTC/JnbWMQ=";
   };
 
-  cargoHash = "sha256-DC/Oiu/hP1wthBIGA7saUHIhnOQOqiOhBd0G+KWzNqY=";
+  cargoHash = "sha256-+JaD+0DgVZgORtlz8TIKtOMieQ1W+JKChmDZIW0m/vk=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
