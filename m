From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balena-cli: 25.2.15 -> 25.2.44
Date: Thu, 26 Nov 2026 20:07:35 +0000
Message-ID: <593810.patch.8262634506d9@nixpkgs.nixlore.dev>
In-Reply-To: <593810@nixpkgs.nixlore.dev>
References: <593810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593810/commits/8262634506d95f3fc01c95d02e3c51b0d8d2a77f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index a834ac221018..d0423645dd11 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -13,16 +13,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "balena-cli";
-  version = "25.2.15";
+  version = "25.2.44";
 
   src = fetchFromGitHub {
     owner = "balena-io";
     repo = "balena-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5lDkoP3uKrsWq/VfYJ77OlCbFRkTV7vgv/NjJuVzypo=";
+    hash = "sha256-OqNVx1+dc5FljalQYGQKZmxXPzGOk6ceFuJI+lCPivk=";
   };
 
-  npmDepsHash = "sha256-4OHqNkSVbVQK5vgKtMtAN2sP1z/IxCShMlCLiTl0UKs=";
+  npmDepsHash = "sha256-lcFYbJmSJt2aDQ/ZmyNqRLgHBZoSsk1e/q6LR9wSfgg=";
 
   makeCacheWritable = true;
 
