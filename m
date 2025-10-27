From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] amazon-q-cli: 1.18.1 -> 1.19.0
Date: Mon, 27 Oct 2025 18:15:22 +0000
Message-ID: <456265.patch.8d8750c580b3@nixpkgs.nixlore.dev>
In-Reply-To: <456265@nixpkgs.nixlore.dev>
References: <456265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456265/commits/8d8750c580b3e0c31c460f6ecc9ade9965b02e45
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-q-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amazon-q-cli/package.nix b/pkgs/by-name/am/amazon-q-cli/package.nix
index 235b5a2c1d07..c55e5ea808db 100644
--- a/pkgs/by-name/am/amazon-q-cli/package.nix
+++ b/pkgs/by-name/am/amazon-q-cli/package.nix
@@ -8,22 +8,22 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "amazon-q-cli";
-  version = "1.18.1";
+  version = "1.19.0";
 
   passthru.updateScript = nix-update-script { };
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-q-developer-cli";
-    tag = finalAttrs.version;
-    hash = "sha256-wAcxXDEadPgyb3OpQXWxOEX3AMtf0ubx0J/H9Iff+rk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2cLbUxyX9MmJU3Q1/b4mfzxEbdLSyEZpljmAancUADU=";
   };
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
   ];
 
-  cargoHash = "sha256-jjx9HBJQ5eTS8+0Wus8hfNPZ+eETKHjjX3BsEq2LRn0=";
+  cargoHash = "sha256-R6aXuqBBSNwD8qR2mVbxSQWUleWc1oaoiq1dYbcnZPk=";
 
   cargoBuildFlags = [
     "-p"
