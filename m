From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cook-cli: add server to buildFeatures
Date: Wed, 30 Sep 2026 19:18:54 +0000
Message-ID: <568765.patch.3eb6ebe515fc@nixpkgs.nixlore.dev>
In-Reply-To: <568765@nixpkgs.nixlore.dev>
References: <568765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568765/commits/3eb6ebe515fc19d8b4caa79e864de735a3b44490
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cook-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
index bc2241469da7..671830d7431c 100644
--- a/pkgs/by-name/co/cook-cli/package.nix
+++ b/pkgs/by-name/co/cook-cli/package.nix
@@ -25,6 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Build without the self-updating feature
   buildNoDefaultFeatures = true;
 
+  buildFeatures = [ "server" ];
+
   nativeBuildInputs = [
     pkg-config
     openssl
