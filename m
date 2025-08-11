From: "threadexio" <pzarganitis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fabric-servers: fix formatting error
Date: Mon, 11 Aug 2025 13:31:44 +0000
Message-ID: <432803.patch.b9c9e086c9ee@nixpkgs.nixlore.dev>
In-Reply-To: <432803@nixpkgs.nixlore.dev>
References: <432803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432803/commits/b9c9e086c9eeb7984eb2afa1debc58813801ad4e
X-GitHub-Login: threadexio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fabric-servers/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/games/fabric-servers/default.nix b/pkgs/games/fabric-servers/default.nix
index dae64d73f0aa..a8faf3ceec7b 100644
--- a/pkgs/games/fabric-servers/default.nix
+++ b/pkgs/games/fabric-servers/default.nix
@@ -5,9 +5,7 @@
 let
   escapeVersion = lib.replaceString "." "_";
 
-  versions = lib.sort
-    (a: b: lib.versionOlder a.version b.version)
-    (lib.importJSON ./versions.json);
+  versions = lib.sort (a: b: lib.versionOlder a.version b.version) (lib.importJSON ./versions.json);
 
   latest = lib.last versions;
 
