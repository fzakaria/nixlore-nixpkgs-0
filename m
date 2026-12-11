From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] versatiles: 5.7.0 -> 5.17.1
Date: Fri, 11 Dec 2026 11:22:05 +0000
Message-ID: <600735.patch.2e3117f2c588@nixpkgs.nixlore.dev>
In-Reply-To: <600735@nixpkgs.nixlore.dev>
References: <600735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600735/commits/2e3117f2c588ffe152d86c12565b552156fefe97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versatiles/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
index f2cc2d55e706..e630db1ff604 100644
--- a/pkgs/by-name/ve/versatiles/package.nix
+++ b/pkgs/by-name/ve/versatiles/package.nix
@@ -14,20 +14,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "versatiles";
-  version = "5.7.0";
+  version = "5.17.1";
 
   src = fetchFromGitHub {
     owner = "versatiles-org";
     repo = "versatiles-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DycA1qDcFvJHgw35NWrS6b/RSToxShf4RjQoF/pv+cQ=";
+    hash = "sha256-+Zn4h8xukpeNJa4sYcwL2oRdu/FCFSvD5oGXRrVzpOQ=";
   };
 
   cargoHash =
     if stdenv.hostPlatform.isDarwin then
       "sha256-NyK2UcROa2GaFLVfZuNkwtjOuiXpjNvmA/7sUidTVAA="
     else
-      "sha256-rcJIyU9GhUi/T2c6UkwCBurLRFare4miGZAunmBnffQ=";
+      "sha256-1f7abMC0nl2NlCYRRrH9Lr+Nn5m4oi+HKwV7jTMmqQ4=";
 
   nativeBuildInputs = [
     pkg-config
