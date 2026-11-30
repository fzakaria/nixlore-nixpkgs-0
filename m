From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcon-cli: 1.7.7 -> 1.10.0
Date: Mon, 30 Nov 2026 11:45:34 +0000
Message-ID: <595526.patch.0a1b3c50d511@nixpkgs.nixlore.dev>
In-Reply-To: <595526@nixpkgs.nixlore.dev>
References: <595526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595526/commits/0a1b3c50d51102ba45299e69de93e34d9e761387
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rcon-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rcon-cli/package.nix b/pkgs/by-name/rc/rcon-cli/package.nix
index 55bd1de3db5e..20a90880fb7a 100644
--- a/pkgs/by-name/rc/rcon-cli/package.nix
+++ b/pkgs/by-name/rc/rcon-cli/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "rcon-cli";
-  version = "1.7.7";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "itzg";
     repo = "rcon-cli";
     tag = finalAttrs.version;
-    hash = "sha256-OuukPDbxkUv8yGFQLBgUQwyiY2o96N1op/eDY1cP4gA=";
+    hash = "sha256-xuOE5arNDz+Fdcu1wwBD1jDl4f2/5F5nwNZteU8/coA=";
   };
 
-  vendorHash = "sha256-MxIofF5Jj+w7gxsO+F48ymtgB3bgSutmC5Jh3GcKCnA=";
+  vendorHash = "sha256-5amzOk0WYzxgBczHbP1lADjDP41l6P9m/pZnNzmLyT4=";
   subPackages = [ "." ];
 
   passthru.updateScript = nix-update-script { };
