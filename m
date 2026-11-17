From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netclient: 1.7.0 -> 1.8.0
Date: Tue, 17 Nov 2026 22:04:01 +0000
Message-ID: <589654.patch.ee76bb9c08a9@nixpkgs.nixlore.dev>
In-Reply-To: <589654@nixpkgs.nixlore.dev>
References: <589654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589654/commits/ee76bb9c08a9583a0f9f28c4cb1018a309db9fe4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netclient/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netclient/package.nix b/pkgs/by-name/ne/netclient/package.nix
index 8b3cecc71167..621b39c8f48c 100644
--- a/pkgs/by-name/ne/netclient/package.nix
+++ b/pkgs/by-name/ne/netclient/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "netclient";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "gravitl";
     repo = "netclient";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-OgCKcfNU0AKAbe+jrmLZ9o7J7xYxIYxcLfdtN6yYEfg=";
+    hash = "sha256-JJ1YfdivmMfLX9hmbhkCwEUmEWUvxj3ZvdCwla6jSco=";
   };
 
-  vendorHash = "sha256-SAJkeuDEVOqNDAUTY8ywSrnbq/lPYIbLtLGGGk882TM=";
+  vendorHash = "sha256-iWCpAz9rG+Inxw2pzf1SRnSOOKN86+lcXV0eNYrFW5I=";
 
   buildInputs = lib.optional stdenv.hostPlatform.isLinux libx11;
 
