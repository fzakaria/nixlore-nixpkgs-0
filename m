From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi: use system libs
Date: Sun, 08 Nov 2026 00:40:09 +0000
Message-ID: <584775.patch.4089a2e3c5e5@nixpkgs.nixlore.dev>
In-Reply-To: <584775@nixpkgs.nixlore.dev>
References: <584775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584775/commits/4089a2e3c5e5dcc9ad4186971dddf487680d9ba7
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index 2ae5bde437df..e185acbddd32 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -8,6 +8,8 @@
   makeBinaryWrapper,
   libgit2,
   openssl,
+  aws-lc,
+  zstd,
   buildPackages,
   versionCheckHook,
   nix-update-script,
@@ -35,6 +37,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libgit2
     openssl
+    aws-lc
+    zstd
   ];
 
   env = {
