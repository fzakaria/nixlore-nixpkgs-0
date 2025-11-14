From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] amazon-q-cli: 1.19.0 -> 1.19.3
Date: Fri, 14 Nov 2025 08:38:02 +0000
Message-ID: <461503.patch.58df0dae0df8@nixpkgs.nixlore.dev>
In-Reply-To: <461503@nixpkgs.nixlore.dev>
References: <461503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461503/commits/58df0dae0df8d4ce68c96d468445fff70457afea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d7040c0cb24ed5ae1bba0b581d649d1934b82869)
---
 pkgs/by-name/am/amazon-q-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/amazon-q-cli/package.nix b/pkgs/by-name/am/amazon-q-cli/package.nix
index c55e5ea808db..bfae82ed8bfe 100644
--- a/pkgs/by-name/am/amazon-q-cli/package.nix
+++ b/pkgs/by-name/am/amazon-q-cli/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "amazon-q-cli";
-  version = "1.19.0";
+  version = "1.19.3";
 
   passthru.updateScript = nix-update-script { };
 
@@ -16,14 +16,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "aws";
     repo = "amazon-q-developer-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2cLbUxyX9MmJU3Q1/b4mfzxEbdLSyEZpljmAancUADU=";
+    hash = "sha256-mIrRSvneeXjlLQoXNCxg5ApdBvHkf+FUoo5ILPkv5tA=";
   };
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
   ];
 
-  cargoHash = "sha256-R6aXuqBBSNwD8qR2mVbxSQWUleWc1oaoiq1dYbcnZPk=";
+  cargoHash = "sha256-ge+ghdRup0ZH8CV6JEr+rOvXf7yZ9EqW2+Via+FF+Us=";
 
   cargoBuildFlags = [
     "-p"
