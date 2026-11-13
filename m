From: "xfnw" <xfnw@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sneakerweb: 1.0.1 -> 1.2.0
Date: Fri, 13 Nov 2026 16:07:12 +0000
Message-ID: <587743.patch.04c6d4b6b2a1@nixpkgs.nixlore.dev>
In-Reply-To: <587743@nixpkgs.nixlore.dev>
References: <587743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587743/commits/04c6d4b6b2a1499a2884fc0a651c9e07d1c3b4b7
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/worm-blossom/sneakerweb/src/tag/1.2.0/CHANGELOG.md
---
 pkgs/by-name/sn/sneakerweb/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sn/sneakerweb/package.nix b/pkgs/by-name/sn/sneakerweb/package.nix
index 979dc502a3b5..d5a43d9cf9c8 100644
--- a/pkgs/by-name/sn/sneakerweb/package.nix
+++ b/pkgs/by-name/sn/sneakerweb/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sneakerweb";
-  version = "1.0.1";
+  version = "1.2.0";
 
   src = fetchFromCodeberg {
     owner = "worm-blossom";
     repo = "sneakerweb";
-    rev = "5b26074b7db7bd5c5200b2ad5263cd79b29134e6";
-    hash = "sha256-QufVMRFu/49M39lJYd3ImlvF+cCWYepx7E/mK3957NY=";
+    tag = finalAttrs.version;
+    hash = "sha256-Fh3nVoHMJmsbJmG1Ps4u1bNKdbYKrPgF7GhrCOXamVw=";
   };
 
-  cargoHash = "sha256-6miju3dsKTHlyt+YMJEIP+Ygpm/wQGW4EVCe7iwOi08=";
+  cargoHash = "sha256-DC/Oiu/hP1wthBIGA7saUHIhnOQOqiOhBd0G+KWzNqY=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
