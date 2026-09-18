From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerion-creds: 0.3.3 -> 0.3.4
Date: Fri, 18 Sep 2026 06:25:21 +0000
Message-ID: <564452.patch.79ee92fa4c8b@nixpkgs.nixlore.dev>
In-Reply-To: <564452@nixpkgs.nixlore.dev>
References: <564452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564452/commits/79ee92fa4c8b37ca0239c37a3197fcfa9631ad76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerion-creds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerion-creds/package.nix b/pkgs/by-name/ae/aerion-creds/package.nix
index 41711804bbfe..83d0be7f9a1c 100644
--- a/pkgs/by-name/ae/aerion-creds/package.nix
+++ b/pkgs/by-name/ae/aerion-creds/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.3.3";
+  version = "0.3.4";
 
   archMap = {
     "x86_64-linux" = "x86_64";
@@ -16,7 +16,7 @@ let
       or (throw "Unsupported architecture: ${stdenv.hostPlatform.system}");
 
   shimHashes = {
-    "x86_64" = "sha256-8WvuQgWTJNe4UpmS6uSYDYm46sIqxJbwVZ/J3CRz0OI=";
+    "x86_64" = "sha256-7PLMiY2Aqx33IsdMMtZd2WLsErWLZTAYV+5TcED0pUU=";
     "aarch64" = "sha256-4RvFbxJGwM70huziY2ELoCouTrtMasgoqFUncBeBFvU=";
   };
 in
