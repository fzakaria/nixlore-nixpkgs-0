From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.blocky: migrate to systemd-nspawn
Date: Sun, 23 Aug 2026 06:56:04 +0000
Message-ID: <555646.patch.bcebfa9a7bad@nixpkgs.nixlore.dev>
In-Reply-To: <555646@nixpkgs.nixlore.dev>
References: <555646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555646/commits/bcebfa9a7bad33ab7ad6192c526c993cc85bf4de
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/blocky.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/blocky.nix b/nixos/tests/blocky.nix
index 99ba6bf8b719..33bf2adf8702 100644
--- a/nixos/tests/blocky.nix
+++ b/nixos/tests/blocky.nix
@@ -1,7 +1,7 @@
 {
   name = "blocky";
 
-  nodes = {
+  containers = {
     server =
       { pkgs, ... }:
       {
