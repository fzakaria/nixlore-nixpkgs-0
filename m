From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.alloy: migrate to container
Date: Sun, 23 Aug 2026 06:10:19 +0000
Message-ID: <555637.patch.02386a3f1ad7@nixpkgs.nixlore.dev>
In-Reply-To: <555637@nixpkgs.nixlore.dev>
References: <555637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555637/commits/02386a3f1ad71d06ceff266d96882a587ab5b51c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zoom zoom zoom much faster

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/alloy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/alloy.nix b/nixos/tests/alloy.nix
index aad9568ef471..8a2325aceea4 100644
--- a/nixos/tests/alloy.nix
+++ b/nixos/tests/alloy.nix
@@ -1,7 +1,7 @@
 { lib, ... }:
 
 let
-  nodes = {
+  containers = {
     machine = {
       services.alloy = {
         enable = true;
@@ -20,7 +20,7 @@ in
     ];
   };
 
-  inherit nodes;
+  inherit containers;
 
   testScript = ''
     start_all()
